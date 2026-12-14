#!/usr/bin/env bash
set -euo pipefail

if [[ $# -gt 1 ]]; then
    echo "usage: git-auto-commit [ブランチ名]" >&2
    exit 1
fi

if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    echo "Git リポジトリ内で実行してください" >&2
    exit 1
fi

branch="$(git branch --show-current)"
if [[ $# -eq 1 ]]; then
    branch="$1"
fi

git switch "$branch"

if git diff --staged --quiet; then
    echo "全ての変更をステージングします"
    git add -A

    if git diff --staged --quiet; then
        echo "コミットする変更がありません"
        exit 0
    fi
fi

git commit -m "$(date +'%F %T')"
git push origin "$branch"
