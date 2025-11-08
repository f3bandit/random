# PowerShell script to upload a local file to Dropbox
# Replace <ACCESS_TOKEN> and <LOCAL_FILE_PATH> safely

$accessToken = "sl.u.AGHvjAtIjO8UqUElJfRrMkQVxY8AUI3JN5PyRGYjutyzTDJ9tITjPOjbzaWbjJwJw-fird9LHoz8wLbpEZiVq9p8bfThKMU639RqlYbE4Cds9LfIAVxy1cbxeTzYIjuNmKrn2S5_3-LdmAwSIvP2auQEo6aC_f51z-EZ_UOIUukJzwG_YtV_Qis-pFum1wzJvzfJ5EXR6jydwr4hs9lyqF-tqZhDWK_mQ9LCasGCPciyU3Q3C2YWOJJqmv4q8tgzDY17dEpmkV62uSDrocSE2g6BxcPo_KGUvfUH0BwiPb72QN9cDYt661agRbYEeW-EdthXVXScGYkoSyY_jOCZ9ou85Na-Um4s7GcothWoP0nBjaIfAfQllMvIoq5Cqqxm8cest0rRimhGUDNg8Cu54y5UDh3UBnHhazRtqTcusIslHNeHVpisONM37aRWy6pb51hsds-pz3e9ECrwLjlxkl-tu1oyBnlJKMHIysDKz1u4ixgZQQwS09rLEA3CzUUUxqaE5icSE_IYJqyLsX1IlJuV_HUQujuRYLaM8FuSuvhMq1M7uoNkBfqWcFJci_iTSDPc9PsJLbbMLc17xlPw-18NSg-XXFRBhQ5_TTszEkJdiaruFbtIwpnS-wOoH_8dyt-FdY1k3BBJY1BjYGDTtLGELbmcCPIg86CIeTNDTnueWmDm77R5_9bMXdpqwjc2oOMPv8yl06TUDpdTqFevE5f1jTKID3thGFGjbIR2hGvPTj0aZOyBZTZk40UqMk5i0QfSqugYYU2oH-V9-2ul969HvWztWaX6sZ7tkiZIJyr7g5qmOe7eSjLOnr7N_QCXk_okogGnHHwZZjIuksZjSkqQh9cC_C-WxPc6Wo6EvfeJUbpk8gU0NoZ4wh-wDrP4xTi6ZCQZiQs0juFzdjI8FMRUAIOXjcAy_QxhTw_djTm12e-OtbSNbymubPiJWbUDyphRX_eKz7qvLjI1X8xSLrFeStnWP12KM7YN6AucbAgXwlNgkooAbZf4eww-YZcLAO1HsXxQmI3Yy8OM71lyJK3Wubr94JDh_M2V1bxsOFkpF9eARJSYZQ8on4KFATe1xa-zfOK0p4_SloK8Vjali9oE9BIegnQ_pQNuoEcfd4GknzRXKwIEK6roO6LVVqylmSyY7ZnewEewas0EoqKgZ1IHKVY_AS9dxaoWEGEktBBPM6Q_vb2_BxiXRO1rphNQWiD32TzRwKmNraRFPzzLQLxJqeEUrIWA7x5MXr3j1sk7M7ye4TDBf6lplgSaAJYjs-YekQgSVD-_kScWLh75M-qo"
$localFilePath = "C:\Users\Public\example.txt"
$dropboxPath = "/uploads/example.txt"

$headers = @{
    "Authorization" = "Bearer $accessToken"
    "Dropbox-API-Arg" = "{`"path`":`"$dropboxPath`", `"mode`":{`".tag`":`"add`"}}"
    "Content-Type" = "application/octet-stream"
}

Invoke-RestMethod -Uri "https://content.dropboxapi.com/2/files/upload" `
    -Method Post `
    -Headers $headers `
    -InFile $localFilePath
