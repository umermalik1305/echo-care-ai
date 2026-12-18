@echo off
setlocal
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is required. Install Node.js 20.19 or newer, then rerun this file.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo npm is required. Reinstall Node.js, then rerun this file.
  pause
  exit /b 1
)

echo Installing EchoCare dependencies...
call npm --prefix frontend ci
if errorlevel 1 (
  echo Dependency installation failed.
  pause
  exit /b 1
)

echo Starting EchoCare...
call npm --prefix frontend run dev -- --host 0.0.0.0
pause
