@echo off
title AI Desktop Assistant
cd /d "%~dp0tools"

echo Starting hotkey overlay...
if exist "C:\Program Files\AutoHotkey\AutoHotkey.exe" (
    start "" "C:\Program Files\AutoHotkey\AutoHotkey.exe" "vt_overlay.ahk"
)

cd /d "%~dp0"
set "PYTHONPATH=%~dp0"
echo Starting AI assistant...
if exist "venv\Scripts\activate.bat" call venv\Scripts\activate.bat
start "" python core\main_controller.py

echo.
echo ============================================
echo HOTKEYS ACTIVE:
echo   Ctrl+Alt+H     = Show/Hide VTube Studio
echo   Ctrl+Alt+A     = Toggle Overlay
echo   Ctrl+Alt+Space = Push-to-talk (hold)
echo   Ctrl+Alt+T     = Type command
echo ============================================
timeout /t 5
