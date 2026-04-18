@echo off
setlocal

cd /d "%~dp0"

where php >nul 2>&1
if errorlevel 1 (
    echo [ERROR] PHP is not installed or not in PATH.
    echo Install PHP and add it to PATH, then run this file again.
    exit /b 1
)

echo.
echo ==========================================
echo   DIU Roommate Finder - Local Run Helper
echo ==========================================
echo.
echo 1) Ensure MySQL server is running.
echo 2) Create database: diu_roommate_finder
echo 3) Import database.sql into that database.
echo.
echo Starting PHP server at http://localhost:8000 ...
echo Press Ctrl+C to stop.
echo.

php -S localhost:8000

endlocal
