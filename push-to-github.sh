#!/bin/bash
# GitHub 推送助手脚本
# 用法：./push-to-github.sh

echo "=== 服务申诉报告技能包 - GitHub 推送助手 ==="
echo ""

REPO_DIR="/Users/zenghuiji/Desktop/服务申诉报告技能包"
cd "$REPO_DIR" || exit 1

echo "1. 检查远程仓库..."
git remote -v

echo ""
echo "2. 检查当前提交..."
git log --oneline -3

echo ""
echo "3. 准备推送到 GitHub..."
echo "   仓库地址: https://github.com/jizenghui81/fuwushensu"
echo ""

# 检查是否有 gh CLI
if command -v gh &> /dev/null; then
    echo "✅ 检测到 gh CLI，尝试自动推送..."
    gh auth status
    git push -u origin main
else
    echo "⚠️ 未检测到 gh CLI"
    echo ""
    echo "请按以下步骤之一操作："
    echo ""
    echo "【方案 A：使用 GitHub Token（推荐）】"
    echo "1. 打开 https://github.com/settings/tokens"
    echo "2. 生成一个 Personal Access Token（勾选 repo 权限）"
    echo "3. 复制 Token"
    echo "4. 在终端执行以下命令："
    echo ""
    echo "   cd \"$REPO_DIR\""
    echo "   git remote set-url origin https://<你的Token>@github.com/jizenghui81/fuwushensu.git"
    echo "   git push -u origin main"
    echo ""
    echo "【方案 B：安装 GitHub CLI】"
    echo "1. 安装 gh: brew install gh"
    echo "2. 登录: gh auth login"
    echo "3. 推送: cd \"$REPO_DIR\" && git push -u origin main"
    echo ""
fi
