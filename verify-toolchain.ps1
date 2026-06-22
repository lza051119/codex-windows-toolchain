$ErrorActionPreference = "Continue"

$commands = @(
  @{
    Name = "Poppler pdfinfo"
    Path = "D:\Tools\poppler\Library\bin\pdfinfo.exe"
    Args = @("-v")
  },
  @{
    Name = "qpdf"
    Path = "D:\Tools\qpdf\bin\qpdf.exe"
    Args = @("--version")
  },
  @{
    Name = "Tectonic"
    Path = "D:\Tools\tectonic\tectonic.exe"
    Args = @("--version")
  },
  @{
    Name = "osslsigncode"
    Path = "D:\AgentOSTools\osslsigncode-2.13\bin\osslsigncode.exe"
    Args = @("--version")
  }
)

foreach ($cmd in $commands) {
  Write-Host ""
  Write-Host "== $($cmd.Name) =="

  if (-not (Test-Path -LiteralPath $cmd.Path)) {
    Write-Warning "Missing: $($cmd.Path)"
    continue
  }

  & $cmd.Path @($cmd.Args)
}

Write-Host ""
Write-Host "LibreOffice is intentionally not included. Install it separately if document conversion is needed."
