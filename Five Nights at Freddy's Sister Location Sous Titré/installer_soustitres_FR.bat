@echo off
setlocal
rem Sous-titres (Mat60) - Five Nights at Freddy's: Sister Location
rem Glisse le .exe du jeu sur ce fichier, ou mets ce dossier a cote du .exe et double-clique.
set "FNAFDIR=%~dp0"
set "FNAFEXE=%~1"
set "BATF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$f=[IO.File]::ReadAllText($env:BATF); iex $f.Substring($f.IndexOf('#'+'PSDEBUT'))"
echo.
pause
exit /b
#PSDEBUT
$ErrorActionPreference = 'Stop'
$here = $env:FNAFDIR
$pat = Get-ChildItem -LiteralPath $here -Filter *.patch | Select-Object -First 1
if (-not $pat) { Write-Host 'Fichier .patch introuvable a cote de ce .bat.'; return }
$p = [IO.File]::ReadAllBytes($pat.FullName)
if ([Text.Encoding]::ASCII.GetString($p, 0, 10) -ne 'FNAFPATCH2') { Write-Host 'Fichier .patch abime.'; return }
$origSize = [BitConverter]::ToUInt64($p, 10)
$outSize = [BitConverter]::ToUInt64($p, 18)
$nops = [BitConverter]::ToUInt32($p, 26)
$exe = $null
if ($env:FNAFEXE) {
  $exe = Get-Item -LiteralPath $env:FNAFEXE
} else {
  $exe = Get-ChildItem -LiteralPath $here -Filter *.exe | Where-Object { $_.Length -eq $origSize } | Select-Object -First 1
  if (-not $exe) { $exe = Get-ChildItem -LiteralPath (Split-Path $here -Parent) -Filter *.exe | Where-Object { $_.Length -eq $origSize } | Select-Object -First 1 }
}
if (-not $exe) {
  Write-Host 'Je ne trouve pas le jeu.'
  Write-Host "Glisse le .exe du jeu (Five Nights at Freddy's: Sister Location) directement sur ce fichier .bat."
  return
}
if ($exe.Length -ne $origSize) {
  if (Test-Path -LiteralPath (Join-Path $exe.DirectoryName ($exe.BaseName + '_original.exe'))) { Write-Host 'Les sous-titres sont deja installes sur ce jeu.'; return }
  Write-Host "Ce .exe n'est pas la bonne version du jeu (version Steam 1.121 attendue). Rien n'a ete modifie."
  return
}
$dir = $exe.DirectoryName
$src = $exe.FullName
$backup = Join-Path $dir ($exe.BaseName + '_original.exe')
$tmp = Join-Path $dir ($exe.BaseName + '_soustitres.tmp')
Write-Host "Jeu trouve : $src"
Write-Host 'Installation des sous-titres, patiente un peu...'
$inF = [IO.File]::OpenRead($src)
try {
  $outF = [IO.File]::Create($tmp)
  try {
    $buf = New-Object byte[] (8MB); $q = 30
    for ($k = 0; $k -lt $nops; $k++) {
      $t = $p[$q]; $a = [BitConverter]::ToUInt64($p, $q + 1); $n = [BitConverter]::ToUInt64($p, $q + 9); $q += 17
      if ($t -eq 0) {
        $inF.Position = [long]$a; $left = [long]$n
        while ($left -gt 0) {
          $r = $inF.Read($buf, 0, [int][Math]::Min([long]$buf.Length, $left))
          if ($r -le 0) { throw 'lecture interrompue' }
          $outF.Write($buf, 0, $r); $left -= $r
        }
      } else { $outF.Write($p, $q, [int]$n); $q += [int]$n }
    }
  } finally { $outF.Close() }
} finally { $inF.Close() }
if ((Get-Item -LiteralPath $tmp).Length -ne $outSize) { Remove-Item -LiteralPath $tmp -Force; Write-Host "Erreur pendant l'installation, rien n'a ete modifie."; return }
Move-Item -LiteralPath $src -Destination $backup -Force
Move-Item -LiteralPath $tmp -Destination $src -Force
Write-Host ''
Write-Host 'Termine ! Lance le jeu normalement : les sous-titres sont actifs.'
Write-Host "Le jeu d'origine est garde a cote : $($exe.BaseName)_original.exe"
