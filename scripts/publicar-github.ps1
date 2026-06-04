# Ejecutar después de: gh auth login
$ErrorActionPreference = "Stop"
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")

$repo = "AndyPerezMdz.github.io"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

gh auth status | Out-Null

if (git remote get-url origin 2>$null) {
    Write-Host "Remoto origin ya configurado."
} else {
    gh repo create $repo --public --description "Página de perfil (Hugo + Lynx)" --source=. --remote=origin --push
    exit $LASTEXITCODE
}

git push -u origin main
Write-Host ""
Write-Host "Listo. Cuando termine el Action en GitHub:"
Write-Host "  Settings -> Pages -> Branch: gh-pages, folder: / (root)"
Write-Host "  Settings -> Actions -> General -> Read and write permissions"
Write-Host "Sitio: https://andyperezmdz.github.io/"
