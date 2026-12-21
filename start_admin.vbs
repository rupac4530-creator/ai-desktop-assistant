Set fso = CreateObject("Scripting.FileSystemObject")
Set WshShell = CreateObject("WScript.Shell")
rootDir = fso.GetParentFolderName(WScript.ScriptFullName)

' Start Python assistant in visible console
WshShell.Run "cmd /c cd /d """ & rootDir & """ && (if exist venv\Scripts\activate.bat call venv\Scripts\activate.bat) && set PYTHONPATH=" & rootDir & " && python -u core\main_controller.py", 1, False

' Start AutoHotkey for restart/quit hotkeys
ahkExe = "C:\Program Files\AutoHotkey\AutoHotkey.exe"
If fso.FileExists(ahkExe) Then
    WshShell.Run """" & ahkExe & """ """ & rootDir & "\tools\vt_overlay.ahk""", 0, False
End If
