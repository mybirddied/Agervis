@echo off
REM Starts the Agervis main game server headless (no window, no GUI).
REM Use this when running on a machine with no display, e.g. leaving it
REM running in the background or via Task Scheduler.
REM
REM This does NOT use the Electron/Node.js dashboard - the game itself is the server.

setlocal

set GODOT_EXE=C:\Users\MyBir\OneDrive\Documents\Game Dev\Godot\Godot_v4.7-stable_win64_console.exe
set PLAYIT_EXE=C:\Program Files\playit_gg\bin\playit.exe
set SERVER_PORT=24860

if not exist "%GODOT_EXE%" (
	echo ERROR: Godot executable not found at:
	echo   %GODOT_EXE%
	echo Edit this script and fix GODOT_EXE if Godot was moved or updated.
	pause
	exit /b 1
)

echo === Agervis Main Server (headless) ===
echo.

if exist "%PLAYIT_EXE%" (
	echo Checking playit.gg tunnel...
	"%PLAYIT_EXE%" start
	echo.
) else (
	echo WARNING: playit.exe not found at "%PLAYIT_EXE%" - skipping tunnel start.
	echo The server will only be reachable on your local network.
	echo.
)

echo Starting Godot dedicated server on UDP port %SERVER_PORT% ...
echo No window will open. Press Ctrl+C in this console to stop the server.
echo.

cd /d "%~dp0"
"%GODOT_EXE%" --headless --path . -- --main-server --port=%SERVER_PORT%

echo.
echo Server stopped.
pause
