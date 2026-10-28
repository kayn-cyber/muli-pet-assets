param([string]$DshHome)
$ErrorActionPreference = 'Stop'
if (-not $DshHome) {
  if ($env:DSH_HOME) { $DshHome = $env:DSH_HOME }
  else { $DshHome = Join-Path $env:USERPROFILE '.dsh' }
}
$petRoot = Join-Path $DshHome 'dsh-pet/pet'
$configTarget = Join-Path $petRoot 'muli-hd-config.json'
$animationTarget = Join-Path $petRoot 'muli-hd-animation'
if ((Test-Path -LiteralPath $configTarget) -or (Test-Path -LiteralPath $animationTarget)) {
  throw 'muli-hd already exists. Back up or rename the existing pack before installing this revision.'
}
$configSource = Join-Path $PSScriptRoot 'pet/muli-hd-config.json'
$animationSource = Join-Path $PSScriptRoot 'pet/muli-hd-animation'
if (-not (Test-Path -LiteralPath $animationSource -PathType Container)) { throw 'Animation folder is missing.' }
New-Item -ItemType Directory -Path $petRoot -Force | Out-Null
Copy-Item -LiteralPath $animationSource -Destination $animationTarget -Recurse
Copy-Item -LiteralPath $configSource -Destination $configTarget
Write-Host "Installed Muli HD to $petRoot"
Write-Host 'Reload desktop pet configuration or restart DSH. Choose 暮栗·高清 in pet settings.'
