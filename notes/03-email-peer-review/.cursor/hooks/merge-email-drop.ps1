#requires -Version 5.1
<#
.SYNOPSIS
  Cursor sessionStart Hook：刷新邮件待整理队列索引（fail open）。
#>
$ErrorActionPreference = 'Continue'

$hookDir = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
$projectRoot = Split-Path (Split-Path $hookDir -Parent) -Parent
$mergeScript = Get-ChildItem -Path $projectRoot -Filter 'Merge-EmailDrop.ps1' -Recurse -File -ErrorAction SilentlyContinue |
    Select-Object -First 1

try {
    if ($mergeScript) {
        $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $mergeScript.FullName 2>&1
        if ($out) {
            Write-Output ($out | Out-String).Trim()
        }
    }
    else {
        Write-Output "merge-email-drop: script not found (fail open)"
    }
}
catch {
    Write-Output "merge-email-drop: $($_.Exception.Message) (fail open)"
}

exit 0
