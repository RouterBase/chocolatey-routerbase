$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$installDir = Join-Path $toolsDir 'routerbase-cli'
$commandPath = Join-Path $toolsDir 'routerbase.cmd'
$zipPath = Join-Path $toolsDir 'routerbase-cli.zip'

if (Test-Path $commandPath) {
  Remove-Item -Force $commandPath
}

if (Test-Path $zipPath) {
  Remove-Item -Force $zipPath
}

if (Test-Path $installDir) {
  Remove-Item -Recurse -Force $installDir
}
