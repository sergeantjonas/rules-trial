umask 077; echo "$KEY" > "$RUNNER_TEMP/key"
export GIT_SSH_COMMAND="ssh -i $RUNNER_TEMP/key -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new"
git config user.name key; git config user.email key@example.com
git remote set-url origin "git@github.com:$GITHUB_REPOSITORY.git"
try() { echo; echo "== $1"; shift; if "$@" 2>&1; then echo "RESULT: allowed"; else echo "RESULT: refused"; fi; }
git fetch -q origin
live=$(git commit-tree "$(git rev-parse origin/main^{tree})" -p "$(git rev-parse origin/live)" -m "chore: the pipeline writes live")
try "key pushes to live" git push origin "$live:refs/heads/live"
try "key forces live back" git push -f origin "origin/main:refs/heads/live"
new=$(git commit-tree "$(git rev-parse origin/main^{tree})" -p "$(git rev-parse origin/main)" -m "chore: the key writes main")
try "key pushes a new commit to main" git push origin "$new:refs/heads/main"
git switch -q -c flow origin/main; echo "# changed" >> .github/workflows/pipeline.yml; git commit -qam "chore: the key changes a workflow"
try "key pushes a changed workflow" git push -f origin "flow:refs/heads/key-flow"
exit 0
