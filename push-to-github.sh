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

# 读取 PAT（如果环境变量中有）
PAT="${GITHUB_PAT:-}"

if [ -z "$PAT" ]; then
    echo "⚠️ 未检测到 GITHUB_PAT 环境变量"
    echo ""
    echo "请按以下步骤操作："
    echo ""
    echo "【方案 A：使用 GitHub Token（推荐）】"
    echo "1. 打开 https://github.com/settings/tokens"
    echo "2. 生成一个 Personal Access Token（勾选 repo 权限）"
    echo "3. 复制 Token"
    echo "4. 在终端执行以下命令（将 YOUR_TOKEN 替换为实际 Token）："
    echo ""
    echo "   export GITHUB_PAT='YOUR_TOKEN'"
    echo "   cd \"$REPO_DIR\""
    echo "   git remote set-url origin https://jizenghui81:\$GITHUB_PAT@github.com/jizenghui81/fuwushensu.git"
    echo "   git push -u origin main"
    echo "   git remote set-url origin https://github.com/jizenghui81/fuwushensu.git"
    echo ""
    echo "【方案 B：安装 GitHub CLI】"
    echo "1. 安装 gh: brew install gh"
    echo "2. 登录: gh auth login"
    echo "3. 推送: cd \"$REPO_DIR\" && git push -u origin main"
    echo ""
else
    echo "✅ 检测到 GITHUB_PAT，尝试自动推送..."
    git remote set-url origin "https://jizenghui81:${PAT}@github.com/jizenghui81/fuwushensu.git"
    git push -u origin main
    RESULT=$?
    git remote set-url origin https://github.com/jizenghui81/fuwushensu.git
    if [ $RESULT -eq 0 ]; then
        echo ""
        echo "✅ 推送成功！"
        echo "   仓库地址: https://github.com/jizenghui81/fuwushensu"
    else
        echo ""
        echo "❌ 推送失败，请检查网络或 Token 权限"
    fi
fi
