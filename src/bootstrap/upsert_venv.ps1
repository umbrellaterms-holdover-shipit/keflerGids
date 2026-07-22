#!/usr/bin/env pwsh
param()

$ErrorActionPreference = 'Stop'

# Setup script for Python 3.12 venv and editable installation

$VenvDir = ".venv"

# 1. Create venv if it doesn't exist
if (-not (Test-Path $VenvDir)) {
    Write-Host "Creating Python 3.12 virtual environment in '$VenvDir'..." -ForegroundColor Cyan
    
    # Check for the Windows Python Launcher ('py'), fallback to 'python3.12'
    if (Get-Command "py" -ErrorAction SilentlyContinue) {
        py -3.12 -m venv $VenvDir
    } elseif (Get-Command "python3.12" -ErrorAction SilentlyContinue) {
        python3.12 -m venv $VenvDir
    } else {
        Write-Error "Python 3.12 was not found. Ensure 'py' (Python Launcher) or 'python3.12' is available in your PATH."
        exit 1
    }
} else {
    Write-Host "Virtual environment '$VenvDir' already exists." -ForegroundColor Green
}

# Path to the executable inside the venv
$VenvPython = Join-Path $VenvDir "Scripts\python.exe"

if (-not (Test-Path $VenvPython)) {
    Write-Error "Could not find python.exe at '$VenvPython'."
    exit 1
}

# 2. Upgrade pip
Write-Host "Upgrading pip..." -ForegroundColor Cyan
& $VenvPython -m pip install --upgrade pip

# 3. Install current package in editable mode
Write-Host "Installing project in editable mode..." -ForegroundColor Cyan
& $VenvPython -m pip install -e .

Write-Host "Setup complete." -ForegroundColor Green