@echo off
cd /d "%~dp0\.."
where node >nul 2>nul
if errorlevel 1 (
  echo [Error] Node.js was not found. Please install Node.js from https://nodejs.org/ and try again.
  pause
  exit /b 1
)
node scripts\serve.js
pause
