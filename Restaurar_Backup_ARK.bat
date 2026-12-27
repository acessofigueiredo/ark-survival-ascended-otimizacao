@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title Restaurar Backup - ARK: Survival Ascended

set "SRC=%~dp0"
set "BKP=%SRC%Backup_Original"
set "ARK_CFG="

if not exist "%BKP%\Engine.ini" (
    echo [ERRO] Nenhum backup encontrado em %BKP%.
    pause
    exit /b 1
)

if exist "%BKP%\ark_path.txt" (
    set /p ARK_CFG=<"%BKP%\ark_path.txt"
)

if not exist "%ARK_CFG%" (
    set "ARK_CFG=C:\Program Files (x86)\Steam\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows"
)

if not exist "%ARK_CFG%" (
    echo [ERRO] Pasta do ARK nao encontrada em: %ARK_CFG%
    pause
    exit /b 1
)

attrib -R "%ARK_CFG%\Engine.ini" >nul 2>&1
copy /Y "%BKP%\Engine.ini" "%ARK_CFG%\Engine.ini" >nul

echo ====================================================================
echo   Backup restaurado com sucesso em:
echo   %ARK_CFG%\Engine.ini
echo ====================================================================
pause
