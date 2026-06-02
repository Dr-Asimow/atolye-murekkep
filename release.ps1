# release.ps1 — Sürümü yükseltir, commit'ler ve GitHub'a push eder.
#
# Kullanım (PowerShell):
#   .\release.ps1                 -> yama sürümünü artırır (v1.0.1 -> v1.0.2)
#   .\release.ps1 -Part minor     -> minor artırır (v1.0.2 -> v1.1.0)
#   .\release.ps1 -Part major     -> major artırır (v1.1.0 -> v2.0.0)
#   .\release.ps1 -Message "..."  -> özel commit mesajı
#
# Çalışmadan önce index.html içindeki footer'da
#   <span class="version">vX.Y.Z</span>
# satırının bulunması gerekir.

param(
  [ValidateSet('patch', 'minor', 'major')]
  [string]$Part = 'patch',
  [string]$Message
)

$ErrorActionPreference = 'Stop'
Set-Location -Path $PSScriptRoot

$indexPath = Join-Path $PSScriptRoot 'index.html'
$html = Get-Content -Path $indexPath -Raw -Encoding UTF8

# Mevcut sürümü oku
$pattern = '<span class="version">v(\d+)\.(\d+)\.(\d+)</span>'
$match = [regex]::Match($html, $pattern)
if (-not $match.Success) {
  Write-Error "index.html içinde sürüm etiketi bulunamadı: $pattern"
  exit 1
}

$major = [int]$match.Groups[1].Value
$minor = [int]$match.Groups[2].Value
$patch = [int]$match.Groups[3].Value
$old   = "v$major.$minor.$patch"

switch ($Part) {
  'major' { $major++; $minor = 0; $patch = 0 }
  'minor' { $minor++; $patch = 0 }
  'patch' { $patch++ }
}
$new = "v$major.$minor.$patch"

# index.html güncelle
$updated = $html -replace $pattern, "<span class=`"version`">$new</span>"
# Sondaki yeni satırı koruyarak UTF-8 (BOM'suz) yaz
[System.IO.File]::WriteAllText($indexPath, $updated, (New-Object System.Text.UTF8Encoding($false)))

Write-Host "Sürüm: $old -> $new" -ForegroundColor Green

# Commit mesajı
if (-not $Message) { $Message = "Güncelleme $new" }

# Git: ekle, commit, push
git add -A
git -c commit.gpgsign=false commit -m "$Message ($new)"
if ($LASTEXITCODE -ne 0) { Write-Error "git commit başarısız oldu."; exit 1 }

git push
if ($LASTEXITCODE -ne 0) { Write-Error "git push başarısız oldu."; exit 1 }

Write-Host "Push tamamlandı. Site birkaç dakika içinde güncellenir:" -ForegroundColor Green
Write-Host "  https://dr-asimow.github.io/atolye-murekkep/"
