# ============================================================================
# Acelerador de Atualizacoes do ARK: Survival Ascended na Steam
# Adiciona exclusoes no Windows Defender para as pastas de download/patch
# evitando que o antivirus escaneie 150 GB de arquivos em tempo real.
# ============================================================================

$ErrorActionPreference = 'Stop'

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "Solicitando permissao de Administrador..." -ForegroundColor Yellow
    Start-Process powershell -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

# Detecta bibliotecas da Steam automaticamente
$steamLibraries = New-Object System.Collections.Generic.HashSet[string]
$defaultSteam = "C:\Program Files (x86)\Steam"
if (Test-Path $defaultSteam) { [void]$steamLibraries.Add($defaultSteam) }

$vdf = Join-Path $defaultSteam "steamapps\libraryfolders.vdf"
if (Test-Path $vdf) {
    $matches = Select-String -Path $vdf -Pattern '"path"\s+"([^"]+)"'
    foreach ($m in $matches) {
        $lib = $m.Matches[0].Groups[1].Value -replace '\\\\', '\'
        if (Test-Path $lib) { [void]$steamLibraries.Add($lib) }
    }
}

$pathsToExclude = @()
foreach ($lib in $steamLibraries) {
    $pathsToExclude += (Join-Path $lib "steamapps\downloading")
    $pathsToExclude += (Join-Path $lib "steamapps\temp")
    $arkDir = Join-Path $lib "steamapps\common\ARK Survival Ascended"
    if (Test-Path $arkDir) {
        $pathsToExclude += $arkDir
    }
}

if ($pathsToExclude.Count -eq 0) {
    Write-Host "[AVISO] Nenhuma biblioteca Steam encontrada automaticamente." -ForegroundColor Yellow
} else {
    foreach ($p in ($pathsToExclude | Select-Object -Unique)) {
        Add-MpPreference -ExclusionPath $p
        Write-Host "[OK] Exclusao adicionada no Windows Defender: $p" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "Concluido! As proximas atualizacoes do ARK na Steam serao bem mais rapidas." -ForegroundColor Cyan
Read-Host "Pressione Enter para fechar"
