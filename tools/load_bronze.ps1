# Load FalconWorks Bronze Layer

$repoRoot = Split-Path -Parent $PSScriptRoot

$env:DatasetRoot = Join-Path $repoRoot "datasets"

$sqlScript = Join-Path $repoRoot "scripts\bronze\load_bronze.sql"

Write-Host "Starting Bronze Layer ingestion..."

sqlcmd -S ".\SQLEXPRESS" -E -C -b -i "$sqlScript"

if ($LASTEXITCODE -ne 0) {
    Write-Host "Bronze Layer ingestion failed." -ForegroundColor Red
    exit 1
}

Write-Host "Bronze Layer ingestion completed." -ForegroundColor Green