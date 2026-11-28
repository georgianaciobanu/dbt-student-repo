# Dot-source this file before running dbt:
#   . .\set-env.ps1
# or . ..\set-env.ps1 if you're running the script from airbnb/ folder
# !! Do this every time you open a new PowerShell terminal, as env vars are not persisted !!
# First-time only (one-shot per machine):
#   Set-ExecutionPolicy -Scope CurrentUser RemoteSigned

$env:SNOWFLAKE_ACCOUNT = "betgnck-kb03578"
$env:DBT_USER = "dbt"
$env:PRIVATE_KEY_PASSPHRASE = "q"
$env:PRIVATE_KEY = @"
-----BEGIN ENCRYPTED PRIVATE KEY-----
MIIFNTBfBgkqhkiG9w0BBQ0wUjAxBgkqhkiG9w0BBQwwJAQQRGlAJYvfzSoxJjZj
67jVdgICCAAwDAYIKoZIhvcNAgkFADAdBglghkgBZQMEASoEEJeIu6P7IlxAjRRr
JXOTnuAEggTQtT/9rPylurF1HsegakU9z36/Oj0R/otSFzO/XJC0ZuoYaUPg5mR0
LZHGn3I6HTyw0PDuckFmHJvQm/PGk30QvJcInsP5JSYFBF1Zx2LL/AKfOyu2Vylq
WaXRQZ4VqoWtWwXiNUYMbUKDm2PGDEuawILi3V9us+5iB2n+N/eoQdDONUqjTgFn
SJK9+X7L5TdIXWvko1My0qMu7UDQy3bVxkvdfZU1gVneIjv8v+9RGMEGDjOOibf9
fnGsQ58fFaePcoC9b3jDLM5AvztOGd6QL9pGnk4nCbwbGcjjKQDAwc0YeHhgi9VP
OpK2SLgDSDXqID9+u9ITsPppwajiDpMO7XTjTn4z0mKPHBmAPV+FlPWpjHEoSrmM
pJ9TsLmW7MLMpS6mWJVTHu+apkiGPU/p6m7xk/mUjdSVz0JRiWQQ6/V5p5sXl68t
W2aS9FH5KcmfWxFZSwi+FdvrX399+7qvmJY25XpSJ0V3rW5Z8HPryx8G7xOgBcRg
Pd3N1NxVj/vwTUzmzSnC8rvNpXebs8O1zI3j4mZARfKhHHA7t13UvbwiPTcZLy/S
edg4Hu9v+88tLVG8kxcC0SuA+CCzsqPV1I9FQ3WIG2xcNikXK5YA3UWLrhLYLln6
GwyGaU70tRJlak7Iq8SCZSlpUtWXR27rjlPpeu/H/Vxgq7FwcpBQvuJ2joupbpWx
VJUrN4lJ4cLsPOe74ZuhcvvujpOIHeyK2F0i9Lu+i7WjqEGyHwk8MMFg4NDhMBz7
mk0AFBmSAk4ZShwOFYyK2avoMO0DTLaE1UYYtVv7zwOCucB+TeqFMDzPdvCHAxol
qZH5fKucSwHSa6m4xEQ0jLTzXkgwXiscllkSZ5YdWOiuoT9bxAfqPDCX3UpzOTJN
3AuF93v+K+Tnz0MMNZlNLAIGQI7F+TwvhG1/9wS5mY0VvaZC4XgMrgaMBud1pE1g
36G1WOwdNZxSiEpop/rsYO52udRsso5XQNmhaSZx+NS0tmqPmhIoFPlkoR3/4Yms
c+tRrvkGEmDHnOENL6h8YsMeQsZTUGeSvcbHbpWT6scMUS8MnmavTiNmeIcZiVad
Nu6/4ZY/L7qS9YzwVR95zkIgKowgNP5jDm2+Y0viTUYIKQZuggIeJ4UIfA83pRzJ
iNiiPbt2t1PCu7o4i1kF474qakoLwYpTOPElz6e8R0YSXesPd513FgMsbubb7hFl
NW9EieucmUydF/ovBixsuX7Xj0KY+Fn96dr4f7tvsKMF39tpRgTQrTD3Fh7UAu+k
//lb9q2JkkdBg6qsgtQQENQeH4rANWtpcshATa+SqIjZGkhMToVBIEE74PQ+dhyp
KDeeo7s/QeSTnOoMkjwW6vavOVSA7R/fabaquqy8YVI+kjRKSGhdg9G3368Mud69
BkMl6/W7lUoKC35v8EnQOYvbVuJ8WyTPRoVVzbR0zn/QbVmR2V+dPquVtuxbfLS3
KI500gxe20S7GbopDjgyWc9hEJ+3ee0vFs71MpjH680k1qF+KsUk/bVu3/B32h9S
Jc/S1ta46pwkoazL5b2OydxWkn4zJV87eO7xPCw+QSZVlyjpvW1pqO77/MLewHZI
Evy6AO2cHhfXi3QUI9V4OFrJCbsQ312gt+DhYxfAs528UVgC4bRwi48=
-----END ENCRYPTED PRIVATE KEY-----
"@
