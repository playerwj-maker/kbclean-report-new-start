@echo off
setlocal
cd /d "%~dp0"
echo Starting KB Clean local dev server...
npm.cmd run dev
pause
