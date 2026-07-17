$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root
$manifest = Get-Content "$root\assets-manifest.json" -Raw | ConvertFrom-Json
$ok = 0
$fail = 0

foreach ($asset in $manifest) {
    $destination = Join-Path $root ($asset.local_path -replace '/', '\\')
    $folder = Split-Path -Parent $destination
    New-Item -ItemType Directory -Force -Path $folder | Out-Null

    if ((Test-Path $destination) -and ((Get-Item $destination).Length -gt 0)) {
        Write-Host "OK existente: $($asset.local_path)" -ForegroundColor DarkGray
        $ok++
        continue
    }

    $downloaded = $false
    foreach ($url in $asset.remote_candidates) {
        try {
            Write-Host "Descargando $url"
            Invoke-WebRequest -Uri $url -OutFile $destination -UseBasicParsing -TimeoutSec 60
            if ((Test-Path $destination) -and ((Get-Item $destination).Length -gt 0)) {
                $downloaded = $true
                $ok++
                break
            }
        } catch {
            if (Test-Path $destination) { Remove-Item $destination -Force }
        }
    }

    if (-not $downloaded) {
        Write-Warning "No se pudo descargar: $($asset.local_path)"
        $fail++
    }
}

Write-Host ""
Write-Host "Assets correctos: $ok" -ForegroundColor Green
Write-Host "Assets pendientes: $fail" -ForegroundColor $(if ($fail -eq 0) { 'Green' } else { 'Yellow' })
Write-Host "La página dispone de fallback remoto incluso si alguno falla."
