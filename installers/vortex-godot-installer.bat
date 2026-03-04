@echo off
setlocal
title Vortex Desktop Installer (Godot)

echo ===========================================
echo Vortex Desktop Installer - Godot Track
echo ===========================================
echo.

set "PROJECT_ROOT=%~1"
if "%PROJECT_ROOT%"=="" (
  set /p PROJECT_ROOT=Enter full path to your VFX-Pro project folder: 
)

if not exist "%PROJECT_ROOT%\godot\scripts\Build-Windows.ps1" (
  echo.
  echo [ERROR] Could not find "%PROJECT_ROOT%\godot\scripts\Build-Windows.ps1"
  echo Make sure you entered the VFX-Pro repository root.
  pause
  exit /b 1
)

echo.
echo This install may download 250MB+ of Godot/export templates.
choice /M "Continue"
if errorlevel 2 (
  echo Installation canceled.
  exit /b 0
)

echo.
echo Running Godot desktop build...
powershell -NoProfile -ExecutionPolicy Bypass -File "%PROJECT_ROOT%\godot\scripts\Build-Windows.ps1" -InstallGodot
if errorlevel 1 (
  echo [ERROR] Godot build failed.
  pause
  exit /b 1
)

if exist "%PROJECT_ROOT%\godot\build\VortexGodot.exe" (
  echo Launching desktop runtime...
  start "" "%PROJECT_ROOT%\godot\build\VortexGodot.exe"
  exit /b 0
)

echo [ERROR] Build script completed but VortexGodot.exe was not found.
pause
exit /b 1

