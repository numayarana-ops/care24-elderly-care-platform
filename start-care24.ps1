$ErrorActionPreference = "Stop"

$Node = "C:\Users\numay\.cache\codex-runtimes\codex-primary-runtime\dependencies\node\bin\node.exe"
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

if (!(Test-Path $Node)) {
  Write-Host "Bundled Node.js was not found at:"
  Write-Host $Node
  Write-Host ""
  Write-Host "Install Node.js from https://nodejs.org or run this app from Codex's bundled runtime."
  exit 1
}

Set-Location $ProjectRoot
Write-Host "Starting Care24 at http://localhost:4000"
Write-Host "Press Ctrl+C to stop the server."
& $Node ".\server\server.js"
