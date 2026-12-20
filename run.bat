@echo off
setlocal
title Smart Maintenance ^& Complaint Management System

if exist ".venv\Scripts\python.exe" (
    set "PY_EXE=.venv\Scripts\python.exe"
) else (
    set "PY_EXE=python"
)

echo Launching Smart Maintenance ^& Complaint Management System...
"%PY_EXE%" main.py
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Application exited with an error code: %errorlevel%
    pause
)
