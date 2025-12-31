@echo off
title Build Resident Evil Launcher (Windows)
color 0C

echo =====================================================
echo        Resident Evil Launcher - Build Windows
echo =====================================================
echo.

REM --- Vérifie PyInstaller ---
echo [*] Vérification de PyInstaller...
pyinstaller --version >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo [*] PyInstaller introuvable. Installation...
    pip install pyinstaller
)

echo.
echo [*] Nettoyage des anciens builds...
if exist dist rmdir /S /Q dist
if exist build rmdir /S /Q build
if exist "Resident Evil Launcher.spec" del "Resident Evil Launcher.spec"

echo.
echo [*] Construction de l'exe Windows...

REM  --noconsole = pas de console noire
REM  --icon      = utilise umbrella_icon.ico comme icône
pyinstaller main.py ^
  --noconsole ^
  --name "Resident Evil Launcher" ^
  --icon umbrella_icon.ico

echo.
echo =====================================================
echo  Build Windows terminé !
echo  -> dist\Resident Evil Launcher\Resident Evil Launcher.exe
echo =====================================================

echo.
echo [*] Ouverture du dossier de sortie...
start "" "dist\Resident Evil Launcher"

pause
