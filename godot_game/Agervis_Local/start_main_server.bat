@echo off
REM Starts the Agervis main game server (native Godot UDP/ENet networking)
REM in a visible status window, and makes sure the playit.gg tunnel is running
REM so it's reachable from outside.
REM
REM This does NOT use the Electron/Node.js dashboard - the game itself is the server.

setlocal

set GODOT_EXE=C:\Users\MyBir\OneDrive\Documents\Game Dev\Godot\Godot_v4.7-stable_win64.exe
set PLAYIT_EXE=C:\Program Files\playit_gg\bin\playit.exe
set SERVER_PORT=24860

if not exist "%GODOT_EXE%" (
	echo ERROR: Godot executable not found at:
	echo   %GODOT_EXE%
	echo Edit this script and fix GODOT_EXE if Godot was moved or updated.
	pause
	exit /b 1
)

echo === Agervis Main Server ===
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

echo Starting Godot main server on UDP port %SERVER_PORT% ...
echo A status window will open showing the server address. Close it to stop the server.
echo.

cd /d "%~dp0"
"%GODOT_EXE%" --path . -- --main-server --port=%SERVER_PORT%

echo.
echo Server stopped.
pause
