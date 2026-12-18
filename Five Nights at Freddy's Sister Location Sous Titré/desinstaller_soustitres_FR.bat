@echo off
setlocal
rem Retire les sous-titres FR : glisse le .exe du jeu sur ce fichier, ou double-clique s'il est dans le dossier du jeu.
set "FNAFDIR=%~dp0"
set "FNAFEXE=%~1"
set "BATF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$f=[IO.File]::ReadAllText($env:BATF); iex $f.Substring($f.IndexOf('#'+'PSDEBUT'))"
echo.
pause
exit /b
#PSDEBUT
$ErrorActionPreference = 'Stop'
$dir = if ($env:FNAFEXE) { (Get-Item -LiteralPath $env:FNAFEXE).DirectoryName } else { $env:FNAFDIR }
$bak = Get-ChildItem -LiteralPath $dir -Filter *_original.exe | Select-Object -First 1
if (-not $bak) { Write-Host "Rien a desinstaller : pas de jeu d'origine sauvegarde (*_original.exe) dans $dir"; return }
$name = $bak.Name.Substring(0, $bak.Name.Length - '_original.exe'.Length) + '.exe'
$cur = Join-Path $dir $name
if (Test-Path -LiteralPath $cur) { Remove-Item -LiteralPath $cur -Force }
Move-Item -LiteralPath $bak.FullName -Destination $cur -Force
Write-Host "Termine : le jeu d'origine est remis ($name)."
