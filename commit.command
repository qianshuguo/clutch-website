#!/bin/zsh
# Ask for a commit message, then: git add -A, git commit, git push.

cd "$(dirname "$0")" || exit 1

git status --short
echo

if [[ -z "$(git status --porcelain)" ]]; then
  echo "没有需要提交的改动。"
  exit 0
fi

read "msg?Commit 信息: "
if [[ -z "${msg// }" ]]; then
  echo "Commit 信息为空，已取消。"
  exit 1
fi

git add -A || exit 1
git commit -m "$msg" || exit 1

# The first push has no upstream branch yet: set it to origin.
if git rev-parse --abbrev-ref --symbolic-full-name @{u} >/dev/null 2>&1; then
  git push || exit 1
else
  git push -u origin HEAD || exit 1
fi

echo
echo "完成。"
