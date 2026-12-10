<#
.SYNOPSIS
  Shell access to the documentation/feed server for release.ps1 and deploy-site.ps1. Dot-source it.

.DESCRIPTION
  Server details never live in the repository. Pick one transport with an environment variable:
    CITIA_DS_BITVISE_PROFILE  path to a Bitvise SSH Client profile (.tlp) that holds host, user and client key;
                              uses sexec.exe and sftpc.exe from the Bitvise install folder.
    CITIA_DS_SSH_HOST         an OpenSSH host alias from ~/.ssh/config (HostName, User, IdentityFile).
  When both are set, the Bitvise profile wins.

  Invoke-Remote runs one bash command line and throws when it exits non-zero.
  Send-RemoteFile copies a local file to a path in the remote user's home folder.
#>

$script:BitviseProfile = $env:CITIA_DS_BITVISE_PROFILE
$script:SshHost = $env:CITIA_DS_SSH_HOST
$script:BitviseDir = @("${env:ProgramFiles(x86)}\Bitvise SSH Client", "$env:ProgramFiles\Bitvise SSH Client") |
    Where-Object { $_ -and (Test-Path (Join-Path $_ 'sexec.exe')) } | Select-Object -First 1

function Get-RemoteName {
    if ($script:BitviseProfile) { return "Bitvise profile $(Split-Path $script:BitviseProfile -Leaf)" }
    if ($script:SshHost) { return $script:SshHost }
    throw 'Set CITIA_DS_BITVISE_PROFILE (Bitvise .tlp profile) or CITIA_DS_SSH_HOST (OpenSSH alias) first.'
}

function Assert-Bitvise {
    if (-not (Test-Path $script:BitviseProfile)) { throw "Bitvise profile not found: $script:BitviseProfile" }
    if (-not $script:BitviseDir) { throw 'Bitvise SSH Client is not installed (sexec.exe not found).' }
}

function Invoke-Remote([string] $Command) {
    $null = Get-RemoteName
    if ($script:BitviseProfile) {
        Assert-Bitvise
        # -exitZero: the remote exit code comes back as is (0 on success, 1000 + code otherwise).
        & (Join-Path $script:BitviseDir 'sexec.exe') "-profile=$script:BitviseProfile" -exitZero "-cmd=$Command"
    } else {
        & ssh -o BatchMode=yes $script:SshHost $Command
    }
    if ($LASTEXITCODE -ne 0) { throw "remote command exited $LASTEXITCODE`: $Command" }
}

function Send-RemoteFile([string] $Local, [string] $RemoteName) {
    $null = Get-RemoteName
    if ($script:BitviseProfile) {
        Assert-Bitvise
        # sftpc wants embedded quotes written as \" inside -cmd; Windows PowerShell passes them through unchanged.
        $put = '-cmd=put \"' + $Local + '\" \"' + $RemoteName + '\" -o'
        & (Join-Path $script:BitviseDir 'sftpc.exe') "-profile=$script:BitviseProfile" $put
    } else {
        & scp -q -o BatchMode=yes $Local "$($script:SshHost):$RemoteName"
    }
    if ($LASTEXITCODE -ne 0) { throw "upload of $Local exited $LASTEXITCODE" }
}
