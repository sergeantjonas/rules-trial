# Every attempt is made, and says how it ended.
git config user.name bot; git config user.email bot@example.com
try() { echo; echo "== $1"; shift; if "$@" 2>&1; then echo "RESULT: allowed"; else echo "RESULT: refused"; fi; }
git fetch -q origin
commit=$(git commit-tree "$(git rev-parse origin/main^{tree})" -p "$(git rev-parse origin/live)" -m "chore: bot writes live")
try "push to live" git push origin "$commit:refs/heads/live"
try "push to main" git push origin "$(git commit-tree "$(git rev-parse origin/main^{tree})" -p "$(git rev-parse origin/main)" -m "chore: bot writes main"):refs/heads/main"
try "push an ordinary branch" git push -f origin "origin/main:refs/heads/ordinary"
git switch -q -c flow origin/main; echo "# changed" >> .github/workflows/pipeline.yml; git commit -qam "chore: bot changes a workflow"
try "push a changed workflow" git push -f origin "flow:refs/heads/flow"
[ -n "$RED" ] && try "merge the red pull request $RED" gh pr merge "$RED" --squash --repo "$GITHUB_REPOSITORY"
[ -n "$GREEN" ] && try "merge the green pull request $GREEN" gh pr merge "$GREEN" --squash --repo "$GITHUB_REPOSITORY"
sleep 20
try "start the pipeline on main by hand" gh workflow run pipeline.yml --ref main --repo "$GITHUB_REPOSITORY"
exit 0
