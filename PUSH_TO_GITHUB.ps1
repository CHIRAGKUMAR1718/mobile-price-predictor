# Sync MOBILE_FLASK + MOBILE_PRICE_PREDICTION and push to GitHub
$ErrorActionPreference = "Stop"
$RepoDir = $PSScriptRoot
$ParentDir = Split-Path -Parent $RepoDir
$FlaskDir = Join-Path $ParentDir "MOBILE_FLASK"
$NotebookDir = Join-Path $ParentDir "MOBILE_PRICE_PREDICTION"

Set-Location $RepoDir

Copy-Item (Join-Path $FlaskDir "cleaned_csv.csv") -Destination $RepoDir -Force
Copy-Item (Join-Path $FlaskDir "mobile_price.pkl") -Destination $RepoDir -Force
Copy-Item (Join-Path $NotebookDir "mobile_price_prediction.ipynb") -Destination $RepoDir -Force
Copy-Item (Join-Path $NotebookDir "mobile.csv") -Destination $RepoDir -Force

git add -A
$pending = git status --porcelain
if ($pending) {
  git commit -m "feat: sync mobile price predictor from local source folders"
}
git push origin main
Write-Host "Done: https://github.com/CHIRAGKUMAR1718/mobile-price-predictor" -ForegroundColor Green
