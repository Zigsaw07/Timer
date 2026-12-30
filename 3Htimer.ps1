
$url = "https://www.youtube.com/watch?v=fuNl3c5U-Xc"

# Possible Chrome installation paths
$chromePaths = @(
    "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
    "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
)

# Find Chrome
$chrome = $chromePaths | Where-Object { Test-Path $_ } | Select-Object -First 1

if ($chrome) {
    # Open link in Google Chrome
    Start-Process -FilePath $chrome -ArgumentList $url
}
else {
    # Open link in the default browser
    Start-Process $url
}
