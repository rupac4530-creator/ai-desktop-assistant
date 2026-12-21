@echo off
cd /d "%~dp0tools"
start "" "C:\Program Files\AutoHotkey\AutoHotkey.exe" "vt_overlay.ahk"
cd /d "%~dp0"
set "PYTHONPATH=%~dp0"
if exist "venv\Scripts\activate.bat" call venv\Scripts\activate.bat
start "" python core\main_controller.py