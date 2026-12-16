@echo off
title SoleNest E-Commerce Server
echo ========================================================
echo             SoleNest Fullstack Web Server
echo ========================================================
echo.

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed on your system!
    echo Please install Node.js from: https://nodejs.org/
    echo After installing, restart this batch file.
    echo.
    pause
    exit /b
)

if not exist node_modules (
    echo [INFO] Installing required packages...
    call npm install
    echo.
)

echo [INFO] Starting SoleNest Server...
start "" http://localhost:5000
npm start

pause
