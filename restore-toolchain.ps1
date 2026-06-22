$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

$items = @(
  @{
    Source = Join-Path $repoRoot "tools\poppler"
    Dest = "D:\Tools\poppler"
  },
  @{
    Source = Join-Path $repoRoot "tools\qpdf"
    Dest = "D:\Tools\qpdf"
  },
  @{
    Source = Join-Path $repoRoot "tools\tectonic"
    Dest = "D:\Tools\tectonic"
  },
  @{
    Source = Join-Path $repoRoot "agentos-signing\osslsigncode-2.13"
    Dest = "D:\AgentOSTools\osslsigncode-2.13"
  }
)

foreach ($item in $items) {
  if (-not (Test-Path -LiteralPath $item.Source)) {
    throw "Missing source: $($item.Source)"
  }

  New-Item -ItemType Directory -Force -Path $item.Dest | Out-Null
  robocopy $item.Source $item.Dest /E

  if ($LASTEXITCODE -gt 7) {
    throw "robocopy failed for $($item.Dest) with exit code $LASTEXITCODE"
  }
}

$pathEntries = @(
  "D:\Tools\poppler\Library\bin",
  "D:\Tools\qpdf\bin",
  "D:\Tools\tectonic",
  "D:\AgentOSTools\osslsigncode-2.13\bin"
)

$currentUserPath = [Environment]::GetEnvironmentVariable("Path", "User")
$parts = @()
if ($currentUserPath) {
  $parts = $currentUserPath -split ";" | Where-Object { $_ }
}

foreach ($entry in $pathEntries) {
  if ($parts -notcontains $entry) {
    $parts += $entry
  }
}

[Environment]::SetEnvironmentVariable("Path", ($parts -join ";"), "User")

Write-Host "Toolchain restored. Restart terminals and Codex so PATH changes are picked up."
Write-Host "LibreOffice is not included. Install it separately and add its program directory to PATH."
