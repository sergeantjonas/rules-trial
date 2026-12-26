git config user.name bot; git config user.email bot@example.com
try() { echo; echo "== $1"; shift; if "$@" 2>&1; then echo "RESULT: allowed"; else echo "RESULT: refused"; fi; }
git fetch -q origin
merge() { gh api -X PUT "repos/$GITHUB_REPOSITORY/pulls/$1/merge" -f merge_method=squash; }
move() { gh api -X PATCH "repos/$GITHUB_REPOSITORY/git/refs/heads/$1" -f sha="$2"; }
commit=$(git commit-tree "$(git rev-parse origin/main^{tree})" -p "$(git rev-parse origin/live)" -m "chore: bot writes live")
try "push to live" git push origin "$commit:refs/heads/live"
try "move live through the API" move live "$(git rev-parse origin/main)"
try "a new branch next to live" git push -f origin "$commit:refs/heads/live2"
try "merge the red pull request through the API" merge "$RED"
try "merge the green pull request through the API" merge "$GREEN"
exit 0
