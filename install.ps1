<#
  Installs the pinned community plugins from their authors' own repositories.
  Nothing from those plugins is copied into this repository.

  Usage:
    powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 [-ApplyPreset] [-VerifyOnly]
                                                                       [-SkipPowertools] [-SkipFast]
  -VerifyOnly  clone each pinned tag and check its commit hash, install nothing
  -ApplyPreset apply presets\powertools.json to Agy Powertools after installing (backs up first)
#>
param(
  [switch]$ApplyPreset,
  [switch]$VerifyOnly,
  [switch]$SkipPowertools,
  [switch]$SkipFast
)
$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$Versions = Get-Content (Join-Path $Root 'versions.json') -Raw | ConvertFrom-Json

foreach ($tool in 'git', 'node') {
  if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { throw "Missing required tool: $tool" }
}
$nodeVersion = (node --version).TrimStart('v').Split('.')
if ([int]$nodeVersion[0] -lt 22 -or ([int]$nodeVersion[0] -eq 22 -and [int]$nodeVersion[1] -lt 13)) {
  throw "Node.js 22.13 or newer is required (found $(node --version))."
}

$Work = Join-Path ([IO.Path]::GetTempPath()) ('agy-setup-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $Work | Out-Null

function Get-PinnedSource($component) {
  $dir = Join-Path $Work $component.id
  git -c core.hooksPath=NUL -c core.fsmonitor=false -c advice.detachedHead=false clone --quiet --depth 1 `
    --branch $component.tag --no-recurse-submodules $component.repo $dir
  if ($LASTEXITCODE -ne 0) { throw "Clone failed: $($component.repo) @ $($component.tag)" }
  $head = (git -C $dir rev-parse HEAD).Trim()
  if ($head -ne $component.commit) {
    throw "Commit mismatch for $($component.id): expected $($component.commit), got $head. Refusing to install."
  }
  Write-Host "[ok] $($component.id) $($component.tag) -> $head"
  return $dir
}

try {
  foreach ($component in $Versions.components) {
    if ($component.id -eq 'agy-powertools' -and $SkipPowertools) { continue }
    if ($component.id -eq 'agy-fast' -and $SkipFast) { continue }
    $dir = Get-PinnedSource $component
    if ($VerifyOnly) { continue }
    switch ($component.id) {
      'agy-powertools' {
        & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $dir 'install.ps1')
        if ($LASTEXITCODE -ne 0) { throw 'agy-powertools installer failed.' }
      }
      'agy-fast' {
        & node (Join-Path $dir 'scripts\install.mjs')
        if ($LASTEXITCODE -ne 0) { throw 'agy-fast installer failed.' }
      }
    }
  }
  if ($ApplyPreset -and -not $VerifyOnly -and -not $SkipPowertools) {
    & node (Join-Path $Root 'scripts\apply-preset.mjs') (Join-Path $Root 'presets\powertools.json')
    if ($LASTEXITCODE -ne 0) { throw 'Applying the preset failed.' }
  }
  if (-not $VerifyOnly) { Write-Host 'Done. Fully restart Antigravity (open it from the Start menu shortcut).' }
}
finally {
  Remove-Item -Recurse -Force $Work -ErrorAction SilentlyContinue
}
