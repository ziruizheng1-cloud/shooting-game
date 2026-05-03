# Shooting Range - GitHub Push Script
# Run this script in PowerShell to push the game to your GitHub account

$repoName = "shooting-range"
$repoPath = "$PSScriptRoot"

Write-Host "=== Shooting Range - GitHub Push ===" -ForegroundColor Cyan
Write-Host ""

# Step 1: Initialize git (if not already)
if (-not (Test-Path "$repoPath\.git")) {
    Write-Host "[1/5] Initializing git repository..." -ForegroundColor Yellow
    Set-Location $repoPath
    git init
    git branch -M main
} else {
    Write-Host "[1/5] Git already initialized, skipping." -ForegroundColor Gray
    Set-Location $repoPath
}

# Step 2: Add .gitignore
Write-Host "[2/5] Creating .gitignore..." -ForegroundColor Yellow
@"
# macOS
.DS_Store

# Windows
Thumbs.db
desktop.ini

# IDE
.vscode/
.idea/
*.swp
*.swo

# Node
node_modules/
"@ | Out-File -FilePath "$repoPath\.gitignore" -Encoding utf8

# Step 3: Stage and commit
Write-Host "[3/5] Staging and committing files..." -ForegroundColor Yellow
git add -A
git commit -m "Initial commit: Shooting Range game

- First-person target practice simulator
- Pure HTML/CSS/JavaScript, zero dependencies
- 5 rounds of increasing difficulty
- 4 target types (standard, moving, bonus, penalty)
- Combo multiplier system
- Web Audio sound effects
- Clean geometric art style"

# Step 4: Create GitHub repo
Write-Host "[4/5] Creating GitHub repository..." -ForegroundColor Yellow

$ghExists = Get-Command gh -ErrorAction SilentlyContinue

if ($ghExists) {
    # Use GitHub CLI
    $createResult = gh repo create $repoName --public --source=. --remote=origin --push 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Repository created and pushed successfully!" -ForegroundColor Green
        $remoteUrl = gh repo view --json url -q ".url"
        Write-Host "Your game is live at: $remoteUrl" -ForegroundColor Green
    } else {
        Write-Host "gh CLI failed: $createResult" -ForegroundColor Red
        Write-Host ""
        Write-Host "Manual steps:" -ForegroundColor Yellow
        Write-Host "1. Go to https://github.com/new" -ForegroundColor White
        Write-Host "2. Create a repo named '$repoName'" -ForegroundColor White
        Write-Host "3. Then run:" -ForegroundColor White
        Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/$repoName.git" -ForegroundColor Gray
        Write-Host "   git push -u origin main" -ForegroundColor Gray
    }
} else {
    Write-Host "GitHub CLI (gh) not found." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Manual steps to push:" -ForegroundColor White
    Write-Host ""
    Write-Host "1. Create a new repo at: https://github.com/new" -ForegroundColor Cyan
    Write-Host "   Name: $repoName" -ForegroundColor White
    Write-Host "   Visibility: Public (recommended)" -ForegroundColor White
    Write-Host ""
    Write-Host "2. Then run these commands:" -ForegroundColor Cyan
    Write-Host "   cd $repoPath" -ForegroundColor Gray
    Write-Host '   git remote add origin https://github.com/YOUR_USERNAME/'"$repoName"'.git' -ForegroundColor Gray
    Write-Host "   git push -u origin main" -ForegroundColor Gray
}

Write-Host ""
Write-Host "=== Done! ===" -ForegroundColor Cyan
