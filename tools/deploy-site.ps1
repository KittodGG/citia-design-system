<#
.SYNOPSIS
  Publishes the documentation site (with the NuGet feed) and deploys it to the server behind
  https://design.citia-engineering.com. Rolls back to the previous build when the health check fails.

.DESCRIPTION
  - Framework-dependent build: the server runs it with its .NET 10 runtime (/usr/bin/dotnet).
  - Private planning docs (docs/_*) are not shipped.
  - Server layout: app in /opt/citia-ds, systemd unit citia-ds-docs (127.0.0.1:5180, user citia-ds), NuGet feed in
    /var/lib/citia-ds-feed (outside the app folder, so deploying the site never removes published packages),
    nginx + Cloudflare origin certificate in front. The deploy user needs sudo.
  - The server is reached through tools/remote.ps1: set CITIA_DS_BITVISE_PROFILE (Bitvise .tlp profile) or
    CITIA_DS_SSH_HOST (OpenSSH alias). Server details stay out of the repository.

.EXAMPLE
  $env:CITIA_DS_BITVISE_PROFILE = "$HOME\Documents\<profile>.tlp"; powershell -NoProfile -File tools/deploy-site.ps1
#>
param(
    [string] $AppDir = '/opt/citia-ds',
    [string] $Service = 'citia-ds-docs',
    [string] $PublicUrl = 'https://design.citia-engineering.com',
    [int]    $Port = 5180,
    [string] $Dotnet = $(if ($env:DOTNET) { $env:DOTNET } elseif (Test-Path "$env:LOCALAPPDATA\Microsoft\dotnet\dotnet.exe") { "$env:LOCALAPPDATA\Microsoft\dotnet\dotnet.exe" } else { 'dotnet' })
)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$out = Join-Path $root 'artifacts/site'
$tgz = Join-Path $root 'artifacts/citia-ds-site.tgz'
$remoteScript = Join-Path $root 'artifacts/citia-ds-deploy.sh'
. (Join-Path $PSScriptRoot 'remote.ps1')
$remote = Get-RemoteName

function Exec([string] $exe, [string[]] $argv) {
    & $exe @argv
    if ($LASTEXITCODE -ne 0) { throw "$exe exited $LASTEXITCODE" }
}

Write-Host '== Publish (framework-dependent)'
Remove-Item -Recurse -Force $out -ErrorAction SilentlyContinue
Exec $Dotnet @('publish', (Join-Path $root 'site/Citia.DesignSystem.Docs'), '-c', 'Release', '-o', $out, '-warnaserror')

# Internal working notes stay in the repository.
Get-ChildItem (Join-Path $out 'content/docs') -Filter '_*' | Remove-Item -Recurse -Force

Write-Host '== Pack'
Remove-Item -Force $tgz -ErrorAction SilentlyContinue
# Windows tar (bsdtar): GNU tar from Git Bash reads "D:\..." as a remote host.
Exec "$env:SystemRoot\System32\tar.exe" @('-czf', $tgz, '-C', $out, '.')

$sh = @"
set -euo pipefail
APP='$AppDir'; SVC='$Service'; PORT='$Port'
SRC="`$(getent passwd "`${SUDO_USER:-`$USER}" | cut -d: -f6)/citia-ds-site.tgz"
rm -rf "`$APP.new"; install -d -m 0755 "`$APP.new"
tar --no-same-owner --no-same-permissions -xzf "`$SRC" -C "`$APP.new"
chmod -R u=rwX,go=rX "`$APP.new"
rm -rf "`$APP.prev"
if [ -d "`$APP" ]; then mv "`$APP" "`$APP.prev"; fi
mv "`$APP.new" "`$APP"
systemctl restart "`$SVC"
ok=0
for i in `$(seq 1 30); do
  if curl -fsS -o /dev/null "http://127.0.0.1:`$PORT/en/" && curl -fsS -o /dev/null "http://127.0.0.1:`$PORT/id/" \
     && curl -fsS -o /dev/null "http://127.0.0.1:`$PORT/nuget/v3/index.json"; then ok=1; break; fi
  sleep 1
done
if [ "`$ok" != 1 ]; then
  echo "health check failed, rolling back" >&2
  journalctl -u "`$SVC" -n 20 --no-pager >&2 || true
  if [ -d "`$APP.prev" ]; then rm -rf "`$APP.failed"; mv "`$APP" "`$APP.failed"; mv "`$APP.prev" "`$APP"; systemctl restart "`$SVC"; fi
  exit 1
fi
rm -f "`$SRC"
echo "deployed: `$(du -sh "`$APP" | cut -f1), disk `$(df -h / | tail -1 | awk '{print `$5}') used"
"@
[System.IO.File]::WriteAllText($remoteScript, $sh.Replace("`r`n", "`n"), (New-Object System.Text.UTF8Encoding $false))

Write-Host "== Upload to $remote"
Send-RemoteFile $tgz 'citia-ds-site.tgz'
Send-RemoteFile $remoteScript 'citia-ds-deploy.sh'
Invoke-Remote 'sudo bash ~/citia-ds-deploy.sh; s=$?; rm -f ~/citia-ds-deploy.sh; exit $s'

$code = & curl.exe -s -o NUL -w '%{http_code}' "$PublicUrl/nuget/v3/index.json"
Write-Host "== $PublicUrl/nuget/v3/index.json -> $code"
if ("$code" -ne '200') { throw "public feed answered $code" }
