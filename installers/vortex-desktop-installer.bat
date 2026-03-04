@echo off
setlocal
title Vortex Desktop Installer

echo ===========================================
echo Vortex Desktop Installer
echo ===========================================
echo.
echo Launching Godot Desktop Runtime installer...
call "%~dp0Vortex-Godot-Installer.bat"
exit /b %errorlevel%
