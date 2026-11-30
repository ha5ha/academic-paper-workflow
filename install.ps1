$ErrorActionPreference = "Stop"
$TargetDir = Join-Path $HOME ".claude\skills\academic-paper-workflow"
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
Copy-Item -Path "SKILL.md" -Destination (Join-Path $TargetDir "SKILL.md") -Force

Write-Host "✅ 已成功将 academic-paper-workflow 安装到 $TargetDir" -ForegroundColor Green
Write-Host "💡 现在你可以在任意项目的 Claude Code 中直接触发学术论文工作流了！"
