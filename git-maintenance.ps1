$currentPath = (Get-Location).Path
Join-Path $HOME "git" | Get-ChildItem -Attributes Directory+Hidden -ErrorAction SilentlyContinue -Filter ".git" -Recurse | ForEach-Object { Set-Location $_.Parent; &git maintenance start }
Set-Location $currentPath 
