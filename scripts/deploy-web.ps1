# Publishes Science Lab to GitHub Pages: https://kalpaka-studio.github.io/science-lab/
# Copies site/ into the studio site repo (science-lab/), commits and pushes.
#   powershell -ExecutionPolicy Bypass -File scripts\deploy-web.ps1
#   powershell -ExecutionPolicy Bypass -File scripts\deploy-web.ps1 -Target test   (-> .../science-lab-test/ for trying things)
# The site repo is a separate checkout, next to this one: ..\kalpaka-studio-site
param([string]$Target = 'live')
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$site = Join-Path (Split-Path -Parent $root) 'kalpaka-studio-site'
$git = 'C:\Users\sajit\AppData\Local\GitHubDesktop\app-3.6.11\resources\app\git\cmd\git.exe'
if (-not (Test-Path $git)) { $git = 'git' }
if (-not (Test-Path (Join-Path $site '.git'))) { throw "Site repo not found at $site" }
$env:GCM_INTERACTIVE = 'never'

$folder = if ($Target -eq 'test') { 'science-lab-test' } else { 'science-lab' }
$commit = (& $git -C $root rev-parse --short HEAD)
$dirty = (& $git -C $root status --porcelain)
if ($dirty) { Write-Warning 'Science Lab has uncommitted changes; publishing them anyway.'; $commit = "$commit+changes" }

& $git -C $site pull -q --ff-only
if ($LASTEXITCODE) { throw 'git pull on the site repo failed' }

$dest = Join-Path $site $folder
if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
Copy-Item -Recurse (Join-Path $root 'site') $dest

& $git -C $site add -A $folder
& $git -C $site diff --cached --quiet
if ($LASTEXITCODE -eq 0) { Write-Host "Science Lab already up to date ($commit)."; exit 0 }
& $git -C $site commit -q -m "Science Lab $commit ($Target)"
if ($LASTEXITCODE) { throw 'git commit failed' }
& $git -C $site push -q
if ($LASTEXITCODE) { throw 'git push failed' }
Write-Host "Published Science Lab $commit to https://kalpaka-studio.github.io/$folder/ (live in a minute or two)."
