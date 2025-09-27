param(
  [Parameter(Mandatory=$true)]
  [string]$FilePath
)

if (-not (Test-Path $FilePath)) {
  Write-Error "File not found: $FilePath"
  exit 1
}

$bytes = [System.IO.File]::ReadAllBytes($FilePath)
$b64 = [Convert]::ToBase64String($bytes)

# Copy to clipboard and also print to stdout (so you can paste into GitHub secrets)
try {
  $b64 | Set-Clipboard
  Write-Output "Base64 content has been copied to clipboard."
} catch {
  Write-Warning "Could not copy to clipboard; printing to stdout instead."
}

Write-Output $b64
