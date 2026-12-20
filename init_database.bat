@echo off
setlocal
title Smart Maintenance System - Database Initialization

echo ====================================================================
echo   Smart Maintenance ^& Complaint Management System - Database Init
echo ====================================================================
echo.

if exist ".venv\Scripts\python.exe" (
    set "PY_EXE=.venv\Scripts\python.exe"
) else (
    set "PY_EXE=python"
)

if not exist ".env" (
    echo [WARNING] .env file not found. Copying from .env.example...
    copy /Y ".env.example" ".env" >nul
    echo Please edit .env with your MySQL credentials, then re-run init_database.bat.
    pause
    exit /b 1
)

"%PY_EXE%" -m database.init_db
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Database initialization failed. Review the error above and check .env.
    pause
    exit /b 1
)

echo.
set /p CREATE_ADMIN="Would you like to create the first Admin account now? (Y/N): "
if /I "%CREATE_ADMIN%"=="Y" (
    echo.
    "%PY_EXE%" setup_admin.py
)

echo.
echo Done! You can now double-click run.bat to launch the application.
pause
