@echo off
REM This script finds and runs the real Python installation

REM Check common Python install locations
for %%P in (
    "C:\Program Files\Python*\python.exe"
    "C:\Program Files (x86)\Python*\python.exe"
    "%APPDATA%\Python\*\python.exe"
    "%LOCALAPPDATA%\Programs\Python\Python*\python.exe"
) do (
    if exist "%%P" (
        echo Found Python at: %%P
        "%%P" app.py
        exit /b
    )
)

REM If not found in common locations, try to install from Microsoft Store
echo Python not found in common locations.
echo Please install Python from: https://www.python.org/downloads/
echo Or enable it from Microsoft Store by running: python (without arguments)
pause
