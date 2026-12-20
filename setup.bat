@echo off
setlocal
title Smart Maintenance System - Setup

echo ====================================================================
echo   Smart Maintenance ^& Complaint Management System - Environment Setup
echo ====================================================================
echo.

where python >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not added to PATH.
    echo Please install Python 3.10+ from https://www.python.org/downloads/
    pause
    exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
    echo [1/3] Creating virtual environment (.venv)...
    python -m venv .venv
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to create virtual environment.
        pause
        exit /b 1
    )
) else (
    echo [1/3] Virtual environment (.venv) already exists.
)

echo [2/3] Upgrading pip and installing required packages...
".venv\Scripts\python.exe" -m pip install --upgrade pip
".venv\Scripts\pip.exe" install -r requirements.txt
if %errorlevel% neq 0 (
    echo [ERROR] Package installation failed. Check your internet connection.
    pause
    exit /b 1
)

if not exist ".env" (
    echo [3/3] Creating .env from .env.example...
    copy /Y ".env.example" ".env" >nul
    echo       IMPORTANT: Edit .env and set your MySQL DB_PASSWORD before running init_database.bat!
) else (
    echo [3/3] .env file already exists (kept unchanged).
)

echo.
echo [SUCCESS] Setup complete!
echo Next steps:
echo   1. Make sure MySQL Server is installed and running.
echo   2. Open .env in Notepad and update DB_USER / DB_PASSWORD.
echo   3. Double-click init_database.bat to create smart_maintenance_db and tables.
echo   4. Double-click run.bat to launch the application.
echo.
pause
