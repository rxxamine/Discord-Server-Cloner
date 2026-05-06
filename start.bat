@echo off
setlocal

set "nodejs_path="

echo Attempting to find Node.js
timeout /nobreak /t 1 >nul

:loading
echo.
echo Loading.
timeout /nobreak /t 1 >nul
cls

echo.
echo Loading..
timeout /nobreak /t 1 >nul
cls

echo.
echo Loading...
timeout /nobreak /t 1 >nul
cls

for /f "tokens=*" %%i in ('where node') do (
    set "nodejs_path=%%i"
)

if not defined nodejs_path (
    echo Node.js not found. Attempting to install using Scoop (this may fail)...
    where scoop >nul 2>nul
    if %errorlevel% neq 0 (
        echo Installing Scoop...
        echo Once Scoop is installed, please close and restart your terminal.
        powershell -Command "Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression"
        echo.
        pause
        exit /b 1
    )

    echo Installing Node.js using Scoop...
    call scoop install nodejs

    where node >nul 2>nul
    if %errorlevel% neq 0 (
        echo Could not install Node.js automatically. Please install it manually: https://nodejs.org/en
        pause
        exit /b 1
    )

    for /f "tokens=*" %%i in ('where node') do (
        set "nodejs_path=%%i"
    )
)

echo Node.js found at: %nodejs_path%
node --version

if not exist "node_modules" (
    echo Installing dependencies...
    call npm i
)

where tsx >nul 2>nul
if %errorlevel% neq 0 (
    echo Installing tsx...
    call npm i -g tsx
)

tsx .

endlocal