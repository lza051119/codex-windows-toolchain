# Codex Windows Toolchain

Portable Windows tools used by Codex workflows on this machine.

Included:

- `tools/poppler` - Poppler 26.02.0 for PDF rendering, text extraction, and PDF-to-image workflows.
- `tools/qpdf` - qpdf 12.3.2 for PDF splitting, merging, decryption, and structure operations.
- `tools/tectonic` - Tectonic 0.16.9 for LaTeX-to-PDF compilation.
- `agentos-signing/osslsigncode-2.13` - osslsigncode 2.13 for AgentOS Windows signing workflows.

Not included:

- LibreOffice. Install it separately on the new Windows machine. This repo intentionally does not mirror `D:\Tools\LibreOffice`.
- Conda environments.
- Docker data.
- SDKs, app installs, build outputs, and temporary test files.

## Restore On A New Windows Machine

Clone this repository, then run:

```powershell
.\restore-toolchain.ps1
```

By default, it restores tools into:

- `D:\Tools\poppler`
- `D:\Tools\qpdf`
- `D:\Tools\tectonic`
- `D:\AgentOSTools\osslsigncode-2.13`

It also adds these user PATH entries:

- `D:\Tools\poppler\Library\bin`
- `D:\Tools\qpdf\bin`
- `D:\Tools\tectonic`
- `D:\AgentOSTools\osslsigncode-2.13\bin`

Restart terminals and Codex after restoring so PATH changes are picked up.

## LibreOffice

LibreOffice is required for DOCX/PPTX/XLSX conversion and document rendering workflows, but it is not stored in this repository. Install LibreOffice separately and make sure this path, or the equivalent install path, is on PATH:

```text
D:\Tools\LibreOffice\program
```

If you install LibreOffice somewhere else, add its `program` directory to PATH.

## Verify

After restoring, run:

```powershell
.\verify-toolchain.ps1
```
