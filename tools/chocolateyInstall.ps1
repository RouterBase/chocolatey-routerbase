$ErrorActionPreference = 'Stop'

$packageName = 'routerbase'
$version = '0.1.0'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$zipPath = Join-Path $toolsDir 'routerbase-cli.zip'
$installDir = Join-Path $toolsDir 'routerbase-cli'
$expandedDir = Join-Path $toolsDir "routerbase-cli-$version"

Get-ChocolateyWebFile `
  -PackageName $packageName `
  -FileFullPath $zipPath `
  -Url "https://github.com/RouterBase/routerbase-cli/archive/refs/tags/v$version.zip" `
  -Checksum 'df23d6971379ecea12d09b8005977fa1c6e55129fddbaaee7395d4a259ac744e' `
  -ChecksumType 'sha256'

Get-ChocolateyUnzip `
  -FileFullPath $zipPath `
  -Destination $toolsDir

if (Test-Path $installDir) {
  Remove-Item -Recurse -Force $installDir
}

Move-Item $expandedDir $installDir

$commandPath = Join-Path $toolsDir 'routerbase.cmd'
$scriptPath = Join-Path $installDir 'bin\routerbase'

@"
@echo off
ruby "$scriptPath" %*
"@ | Set-Content -Path $commandPath -Encoding ASCII
