#requires -Version 5.1
<#
.SYNOPSIS
  Cursor sessionStart Hook：合并手机 drop 到小助理收件箱（fail open）。
#>
$ErrorActionPreference = 'Continue'

$hookDir = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
$projectRoot = Split-Path (Split-Path $hookDir -Parent) -Parent
$mergeScript = Get-ChildItem -Path $projectRoot -Filter 'Merge-AssistantDrop.ps1' -Recurse -File -ErrorAction SilentlyContinue |
    Select-Object -First 1

try {
    if ($mergeScript) {
        $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $mergeScript.FullName 2>&1
        if ($out) {
            Write-Output ($out | Out-String).Trim()
        }
    }
    else {
        Write-Output "merge-assistant-drop: script not found (fail open)"
    }
}
catch {
    Write-Output "merge-assistant-drop: $($_.Exception.Message) (fail open)"
}

exit 0
