$ErrorActionPreference = 'Stop'

$python = 'C:\Users\27525\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe'
$site = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8000

Set-Location -LiteralPath $site
Write-Host "Serving sensor review site at:"
Write-Host "  http://127.0.0.1:$port/"
Write-Host "For other devices on the same network, use your IPv4 address with port $port."
Write-Host "Keep this window open while people are viewing the site."
& $python -m http.server $port --bind 0.0.0.0
