@echo off
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$pattern = '(?<!!)\[([^\]]+)\]\((?!http|https|mailto|#|/)([^)#\s]+?)(#[^)]+)?\)'; " ^
  "Get-ChildItem -Filter *.md | ForEach-Object { " ^
  "  $content = Get-Content $_.FullName -Raw -Encoding UTF8; " ^
  "  $newContent = [regex]::Replace($content, $pattern, { param($m); $t = $m.Groups[2].Value; if ($t -match '\.[a-zA-Z0-9]{1,5}$') { $m.Value } else { '[' + $m.Groups[1].Value + '](' + $t + '.md' + $m.Groups[3].Value + ')' } }); " ^
  "  if ($content -cne $newContent) { " ^
  "    [System.IO.File]::WriteAllText($_.FullName, $newContent, (New-Object System.Text.UTF8Encoding $false)); " ^
  "    Write-Host 'Обновлён:' $_.Name -ForegroundColor Green " ^
  "  } " ^
  "}"
echo Готово! Ссылки переведены в формат Zed (.md).
pause