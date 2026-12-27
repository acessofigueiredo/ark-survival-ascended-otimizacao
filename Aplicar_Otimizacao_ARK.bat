@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title Otimizador ARK: Survival Ascended (UE5)

set "SRC=%~dp0"
set "BKP=%SRC%Backup_Original"
set "OPT_INI=%SRC%Engine_SystemSettings.ini"
set "ARK_CFG="

echo ====================================================================
echo   OTIMIZADOR ARK: SURVIVAL ASCENDED (UE5)
echo   - Faz backup automatico do Engine.ini original
echo   - Preserva seus saves, mods, controles e plugins do jogo
echo ====================================================================
echo.

if not exist "%OPT_INI%" (
    echo [ERRO] Arquivo Engine_SystemSettings.ini nao encontrado na mesma pasta!
    pause
    exit /b 1
)

REM Tenta localizar automaticamente a instalacao do ARK na Steam
for %%P in (
    "C:\Program Files (x86)\Steam\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows"
    "C:\SteamLibrary\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows"
    "D:\SteamLibrary\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows"
    "D:\Steam\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows"
    "E:\SteamLibrary\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows"
    "F:\SteamLibrary\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows"
    "G:\SteamLibrary\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows"
) do (
    if not defined ARK_CFG (
        if exist "%%~P\Engine.ini" set "ARK_CFG=%%~P"
    )
)

if not defined ARK_CFG (
    echo Nao foi possivel localizar o ARK automaticamente.
    echo Cole o caminho da pasta "ARK Survival Ascended" e aperte Enter:
    echo Exemplo: D:\Jogos\Steam\steamapps\common\ARK Survival Ascended
    set /p "ARK_ROOT=> "
    set "ARK_ROOT=!ARK_ROOT:"=!"
    set "ARK_CFG=!ARK_ROOT!\ShooterGame\Saved\Config\Windows"
)

if not exist "%ARK_CFG%\Engine.ini" (
    echo.
    echo [ERRO] Engine.ini nao encontrado em:
    echo %ARK_CFG%
    echo Abra o jogo pelo menos uma vez antes de rodar o otimizador.
    pause
    exit /b 1
)

echo Pasta detectada:
echo %ARK_CFG%
echo.

if not exist "%BKP%" mkdir "%BKP%"
if not exist "%BKP%\Engine.ini" (
    echo [1/3] Criando backup do seu Engine.ini original em Backup_Original...
    copy /Y "%ARK_CFG%\Engine.ini" "%BKP%\Engine.ini" >nul
) else (
    echo [1/3] Backup original ja existe em Backup_Original (mantido intacto).
)
echo %ARK_CFG%>"%BKP%\ark_path.txt"

echo [2/3] Aplicando [SystemSettings] otimizado no Engine.ini...
attrib -R "%ARK_CFG%\Engine.ini" >nul 2>&1

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$orig = Get-Content -LiteralPath '%BKP%\Engine.ini' -Raw;" ^
    "$orig = [regex]::Replace($orig, '(?ms)\r?\n?\[SystemSettings\].*?(?=(\r?\n\[|\z))', '');" ^
    "$opt  = Get-Content -LiteralPath '%OPT_INI%' -Raw;" ^
    "$final = $orig.TrimEnd() + \"`r`n`r`n\" + $opt.TrimStart();" ^
    "[System.IO.File]::WriteAllText('%ARK_CFG%\Engine.ini', $final, (New-Object System.Text.UTF8Encoding($false)))"

if errorlevel 1 (
    echo [ERRO] Falha ao gravar Engine.ini. Verifique se o jogo esta fechado.
    pause
    exit /b 1
)

echo [3/3] Protegendo Engine.ini como Somente Leitura (para o jogo nao apagar)...
attrib +R "%ARK_CFG%\Engine.ini"

echo.
echo ====================================================================
echo   PRONTO! Otimizacao aplicada com sucesso!
echo   - Engine.ini atualizado e protegido (Somente Leitura).
echo   - Seus saves, mods, audio e controles foram mantidos intactos.
echo   - Para desfazer a qualquer momento, execute Restaurar_Backup_ARK.bat
echo ====================================================================
echo.
pause
