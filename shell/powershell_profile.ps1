Write-Host "`e]0;pwsh`a" -NoNewline

Invoke-Expression (&starship init powershell)
mise activate pwsh | Out-String | Invoke-Expression

# Default Editor
$env:VISUAL = "nvim"
$env:EDITOR = $env:VISUAL
