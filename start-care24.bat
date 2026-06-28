@echo off
set "NODE=C:\Users\numay\.cache\codex-runtimes\codex-primary-runtime\dependencies\node\bin\node.exe"
cd /d "%~dp0"

if not exist "%NODE%" (
  echo Bundled Node.js was not found at:
  echo %NODE%
  echo.
  echo Install Node.js from https://nodejs.org or run this app from Codex's bundled runtime.
  pause
  exit /b 1
)

echo Starting Care24 at http://localhost:4000
echo Press Ctrl+C to stop the server.
"%NODE%" ".\server\server.js"
