$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repo = if ($env:DOTFILES_REPO) { $env:DOTFILES_REPO } else { 'ywjno/dotfiles' }
$ref = if ($env:DOTFILES_REF) { $env:DOTFILES_REF } else { 'master' }
$baseUrl = "https://raw.githubusercontent.com/$repo/$ref"
$ts = Get-Date -Format 'yyyyMMddHHmmss'

$files = @(
  ".gitconfig",
  ".config/lazygit/config.yml",
  ".config/mise/config.toml",
  ".config/sheldon/plugins.toml"
)

function Backup-File {
  param(
    [Parameter(Mandatory = $true)][string]$Target,
    [Parameter(Mandatory = $true)][string]$Timestamp
  )

  $backupPath = "$Target.prefile"
  if (Test-Path -LiteralPath $backupPath) {
    Move-Item -LiteralPath $backupPath -Destination "$backupPath.$Timestamp" -Force
  }
  if (Test-Path -LiteralPath $Target) {
    Copy-Item -LiteralPath $Target -Destination $backupPath -Force
  }
}

foreach ($file in $files) {
  $target = Join-Path $HOME ($file -replace '/', '\')
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $target) | Out-Null

  Backup-File -Target $target -Timestamp $ts
  Invoke-WebRequest -Uri "$baseUrl/$file" -OutFile $target
  Write-Host "Downloaded $file"
}

Write-Host "Downloaded dotfiles from $repo@$ref to $HOME (backups use .prefile and .$ts)."
