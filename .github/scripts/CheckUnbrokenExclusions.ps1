#
# CheckUnbrokenExclusions.ps1 is a PowerShell script designed to check that
# website/.unbroken_exclusions is properly configured to handle the
# versioning system that docusaurus uses.

param()

Write-Host "CheckUnbrokenExclusions"

[string] $WebsiteRoot = Resolve-Path "$PSScriptRoot/../../website"

$StartingLocation = Get-Location
$ErrorCode = 0

try {
    Set-Location -Path $WebsiteRoot

    Write-Host "Running fix-unbroken"
    node fix-unbroken.js
    $ErrorCode = $LastExitCode
    if ($ErrorCode -eq 0) {
        Write-Host "Checking no files have changed"
        $GitOutput = git status --porcelain=v1
        $ErrorCode = $LastExitCode

        if ($GitOutput) {
            $GitDiff = git diff
            Write-Host $GitDiff
            Write-Error "The website/.unbroken_exclusions file is out of sync. Please run 'node fix-unbroken.js' in the website directory and commit the changes."
            $ErrorCode = 1
        }
    }
}
finally {
    Set-Location -Path $StartingLocation
}

exit $ErrorCode
