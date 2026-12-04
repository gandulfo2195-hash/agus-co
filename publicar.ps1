# Publica el sitio en https://agus-co.pages.dev (Cloudflare Pages).
# Uso: clic derecho > "Ejecutar con PowerShell", o en PowerShell: .\publicar.ps1
$ErrorActionPreference = 'Stop'
$origen = $PSScriptRoot
$tmp = Join-Path $env:TEMP 'agus-co-publicar'
if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
New-Item -ItemType Directory $tmp | Out-Null
Copy-Item (Join-Path $origen 'index.html'), (Join-Path $origen 'proyectos.json') $tmp
Copy-Item (Join-Path $origen 'img'), (Join-Path $origen 'videos') $tmp -Recurse
npx --yes wrangler@3 pages deploy $tmp --project-name agus-co --branch main --commit-dirty=true
Remove-Item $tmp -Recurse -Force
Write-Host "Listo: https://agus-co.pages.dev"
