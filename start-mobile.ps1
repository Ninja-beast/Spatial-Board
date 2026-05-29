param(
  [int]$Port = 5500
)

$ErrorActionPreference = 'Stop'
$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Starting Spatial Board in $projectDir" -ForegroundColor Cyan

# Start local HTTP server in a separate terminal window.
Start-Process pwsh -ArgumentList @(
  '-NoExit',
  '-Command',
  "Set-Location '$projectDir'; python -m http.server $Port"
) | Out-Null

Start-Sleep -Seconds 1

# Start localhost.run HTTPS tunnel in a separate terminal window.
Start-Process pwsh -ArgumentList @(
  '-NoExit',
  '-Command',
  "ssh -o StrictHostKeyChecking=no -o ServerAliveInterval=30 -R 80:localhost:$Port nokey@localhost.run"
) | Out-Null

Write-Host "Opened two terminal windows:" -ForegroundColor Green
Write-Host "1) Local server on http://localhost:$Port" -ForegroundColor Green
Write-Host "2) HTTPS tunnel via localhost.run" -ForegroundColor Green
Write-Host "" 
Write-Host "Keep both terminal windows open while using phone access." -ForegroundColor Yellow
Write-Host "Use the HTTPS URL printed by the SSH window on your phone." -ForegroundColor Yellow
