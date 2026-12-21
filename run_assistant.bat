@echo off
title AI Desktop Assistant
cd /d "%~dp0"
set "PYTHONPATH=%~dp0"
if exist "venv\Scripts\activate.bat" call venv\Scripts\activate.bat

echo ============================================
echo    AI Desktop Assistant
echo    Starting...
echo ============================================
echo.

python core\main_controller.py

pause
