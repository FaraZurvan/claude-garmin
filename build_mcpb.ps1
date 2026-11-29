# Builds dist\garmin.mcpb - the one-click Claude Desktop extension.
# Needs Node.js (for npx). Run from the repo folder:  .\build_mcpb.ps1
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force dist | Out-Null
npx -y @anthropic-ai/mcpb validate manifest.json
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
npx -y @anthropic-ai/mcpb pack . dist\garmin.mcpb
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host ""
Write-Host "Done: dist\garmin.mcpb  (double-click it to install in Claude Desktop)"
