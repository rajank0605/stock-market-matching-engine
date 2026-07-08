@echo off
setlocal
set ROOT=%~dp0
set NODE_EXE=%ProgramFiles%\nodejs\node.exe
set NPM_EXE=%ProgramFiles%\nodejs\npm.cmd

if not exist "%NODE_EXE%" (
  echo Node.js was not found at %NODE_EXE%
  echo Install Node.js from https://nodejs.org/ and try again.
  exit /b 1
)

start "Backend" cmd /k "cd /d "%ROOT%backend" && "%NODE_EXE%" server.js"
start "Frontend" cmd /k "cd /d "%ROOT%frontend" && "%NPM_EXE%" run dev -- --host 127.0.0.1 --port 5173"

echo Backend starting on http://127.0.0.1:4000
echo Frontend starting on http://127.0.0.1:5173
pause
