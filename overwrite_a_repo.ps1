# .\overwrite_a_repo.ps1
# まずはこのファイルをWorkspace/publicReposディレクトリ内にある各リポジトリのルートディレクトリにコピーする。
# First, copy this file to the root directory of each repository located within the `Workspace/publicRepos` directory.
# カレントディレクトリをこのスクリプトの所在地に変更する。
cd $PSScriptRoot
git checkout --orphan temp_clean_branch
git add -A
git commit -m "Clean history snapshot"
git branch -D main
git branch -m main
git push --force origin main
git reflog expire --expire=now --all
git gc --prune=now
