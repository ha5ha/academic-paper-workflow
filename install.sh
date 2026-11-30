#!/usr/bin/env bash
set -e

TARGET_DIR="$HOME/.claude/skills/academic-paper-workflow"
mkdir -p "$TARGET_DIR"
cp SKILL.md "$TARGET_DIR/SKILL.md"

echo "✅ 已成功将 academic-paper-workflow 安装到 $TARGET_DIR"
echo "💡 现在你可以在任意项目的 Claude Code 中直接触发学术论文工作流了！"
