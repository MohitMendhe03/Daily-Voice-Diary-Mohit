@echo off
cd /d "%~dp0"
set PY=python
where py >nul 2>nul && set PY=py
echo VoiceDesk is running. Keep this window open. Close it to stop.
start "" cmd /c "timeout /t 2 >nul & start chrome http://localhost:8765"
%PY% -m http.server 8765 --bind 127.0.0.1
echo If you see an error above, check that Python is installed.
pause
