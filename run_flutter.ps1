<#
  Helper script to run `flutter` from the nested project folder.
  Usage (from this outer folder):
    .\run_flutter.ps1 run -d chrome
    .\run_flutter.ps1 pub get
  It forwards all arguments to the `flutter` command after changing into
  the inner project directory `flutter_application_finall_project`.
#>
param(
    [Parameter(ValueFromRemainingArguments=$true)]
    $RemainingArgs
)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectDir = Join-Path $scriptDir 'flutter_application_finall_project'
if (-not (Test-Path $projectDir)) {
    Write-Error "Expected project folder not found: $projectDir"
    exit 1
}

Set-Location $projectDir

if ($RemainingArgs.Count -eq 0) {
    flutter
} else {
    flutter @RemainingArgs
}
