$projects = @(
    "noterplusfire02",
    "noterplusfire36",
    "noterplusfire32",
    "noterplusfire30",
    "noterplusfire25",
    "noterplusfire21",
    "noterplusfire06",
    "noterplusfire18"
)

$success = @()
$failed  = @()

foreach ($project in $projects) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Deploying to: $project" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan

    firebase deploy --only hosting --project $project

    if ($LASTEXITCODE -eq 0) {
        $success += $project
        Write-Host "OK  $project" -ForegroundColor Green
    } else {
        $failed += $project
        Write-Host "FAILED  $project" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "======== DEPLOY SUMMARY ========" -ForegroundColor Yellow
Write-Host "Succeeded ($($success.Count)):" -ForegroundColor Green
$success | ForEach-Object { Write-Host "  + $_" -ForegroundColor Green }

if ($failed.Count -gt 0) {
    Write-Host "Failed ($($failed.Count)):" -ForegroundColor Red
    $failed | ForEach-Object { Write-Host "  x $_" -ForegroundColor Red }
}
