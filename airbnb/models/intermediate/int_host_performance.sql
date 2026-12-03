WITH hosts AS (
    SELECT
        host_id,
        host_name,
        created_at AS host_created_at,
        is_superhost AS host_is_superhost
    FROM {{ ref('dim_hosts_cleansed') }}
),

listing_metrics AS (
    SELECT
        host_id,
        COUNT(DISTINCT listing_id) AS total_listings,
        AVG(price) AS avg_listing_price,
        MIN(price) AS min_listing_price,
        MAX(price) AS max_listing_price,
        COUNT(DISTINCT CASE WHEN room_type = 'Entire home/apt' THEN listing_id END) AS entire_home_count,
        COUNT(DISTINCT CASE WHEN room_type = 'Private room' THEN listing_id END) AS private_room_count,
        COUNT(DISTINCT CASE WHEN room_type = 'Shared room' THEN listing_id END) AS shared_room_count,
        COUNT(DISTINCT CASE WHEN room_type = 'Hotel room' THEN listing_id END) AS hotel_room_count,
        AVG(minimum_nights) AS avg_minimum_nights
    FROM {{ ref('dim_listings_cleansed') }}
    GROUP BY host_id
),

host_performance AS (
    SELECT
        h.host_id,
        h.host_name,
        h.host_created_at,
        h.host_is_superhost,
        COALESCE(l.total_listings, 0) AS total_listings,
        l.avg_listing_price,
        l.min_listing_price,
        l.max_listing_price,
        COALESCE(l.entire_home_count, 0) AS entire_home_count,
        COALESCE(l.private_room_count, 0) AS private_room_count,
        COALESCE(l.shared_room_count, 0) AS shared_room_count,
        COALESCE(l.hotel_room_count, 0) AS hotel_room_count,
        l.avg_minimum_nights,
        CASE
            WHEN COALESCE(l.total_listings, 0) = 0 THEN 'inactive'
            WHEN l.total_listings = 1 THEN 'single_listing'
            WHEN l.total_listings BETWEEN 2 AND 5 THEN 'small_portfolio'
            WHEN l.total_listings BETWEEN 6 AND 15 THEN 'medium_portfolio'
            ELSE 'large_portfolio'
        END AS portfolio_size,
        CASE
            WHEN h.host_is_superhost = 't' THEN 'superhost'
            ELSE 'standard'
        END AS host_status,
        CASE
            WHEN h.host_created_at IS NULL THEN 'unknown'
            WHEN DATEDIFF('day', h.host_created_at, CURRENT_DATE()) < 365 THEN 'new_host'
            WHEN DATEDIFF('day', h.host_created_at, CURRENT_DATE()) <= 1095 THEN 'experienced_host'
            ELSE 'veteran_host'
        END AS host_tenure,
        CASE
            WHEN COALESCE(l.total_listings, 0) = 0 THEN NULL
            WHEN COALESCE(l.entire_home_count, 0) >= COALESCE(l.private_room_count, 0)
                AND COALESCE(l.entire_home_count, 0) >= COALESCE(l.shared_room_count, 0)
                AND COALESCE(l.entire_home_count, 0) >= COALESCE(l.hotel_room_count, 0)
                THEN 'entire_home'
            WHEN COALESCE(l.private_room_count, 0) >= COALESCE(l.shared_room_count, 0)
                AND COALESCE(l.private_room_count, 0) >= COALESCE(l.hotel_room_count, 0)
                THEN 'private_room'
            WHEN COALESCE(l.shared_room_count, 0) >= COALESCE(l.hotel_room_count, 0)
                THEN 'shared_room'
            ELSE 'hotel_room'
        END AS dominant_room_type
    FROM hosts h
    LEFT JOIN listing_metrics l
        ON h.host_id = l.host_id
)

SELECT *
FROM host_performance
