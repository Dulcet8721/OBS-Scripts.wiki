@echo off
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "Get-ChildItem -Filter *.md | ForEach-Object { " ^
  "  $content = Get-Content $_.FullName -Raw -Encoding UTF8; " ^
  "  $newContent = [regex]::Replace($content, '\[([^\]]+)\]\((?!http|https|mailto|#|/)([^)#\s]+?)\.md(#[^)]+)?\)', '[$1]($2$3)'); " ^
  "  if ($content -cne $newContent) { " ^
  "    [System.IO.File]::WriteAllText($_.FullName, $newContent, (New-Object System.Text.UTF8Encoding $false)); " ^
  "    Write-Host 'Обновлён:' $_.Name -ForegroundColor Cyan " ^
  "  } " ^
  "}"
echo Готово! Ссылки возвращены в формат GitHub Wiki.
pause
