# start.ps1

# 1. Walk up parent directories to find pyproject.toml
$TargetDir = $PSScriptRoot
if (-not $TargetDir) { $TargetDir = $PWD.Path }

while ($TargetDir -and -not (Test-Path (Join-Path $TargetDir "pyproject.toml"))) {
    $Parent = Split-Path $TargetDir -Parent
    if ($Parent -eq $TargetDir) { break } # Reached drive root
    $TargetDir = $Parent
}

if (Test-Path (Join-Path $TargetDir "pyproject.toml")) {
    Set-Location $TargetDir
    Write-Host "Working directory set to: $TargetDir" -ForegroundColor Green
} else {
    Write-Error "Could not find 'pyproject.toml' in any parent directory."
    exit 1
}

# 2. Call upsert_venv.ps1
$UpsertScript = Join-Path $TargetDir "src\bootstrap\upsert_venv.ps1"

if (Test-Path $UpsertScript) {
    & $UpsertScript
} else {
    Write-Error "Could not find upsert script at '$UpsertScript'."
    exit 1
}

# 3. Activate the virtual environment
$ActivateScript = Join-Path $TargetDir ".venv\Scripts\Activate.ps1"

if (Test-Path $ActivateScript) {
    Write-Host "Activating virtual environment..." -ForegroundColor Cyan
    # Dot-source the activation script so environment variables apply to the current scope
    . $ActivateScript
} else {
    Write-Error "Could not find activation script at '$ActivateScript'."
    exit 1
}