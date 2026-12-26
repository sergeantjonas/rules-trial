git config user.name bot; git config user.email bot@example.com
try() { echo; echo "== $1"; shift; if "$@" 2>&1; then echo; echo "RESULT: allowed"; else echo; echo "RESULT: refused"; fi; }
git fetch -q origin
move() { gh api -X PATCH "repos/$GITHUB_REPOSITORY/git/refs/heads/$1" -f sha="$2" --jq .object.sha; }
commit=$(git commit-tree "$(git rev-parse origin/main^{tree})" -p "$(git rev-parse origin/live)" -m "chore: bot writes live again")
git push -q -f origin "$commit:refs/heads/live3"
try "move live to another commit through the API" move live "$commit"
file() { gh api -X PUT "repos/$GITHUB_REPOSITORY/contents/deploy.json" -f message="chore: bot" -f branch="$1" -f content="$(echo x | base64)" --jq .commit.sha; }
try "write a file on live through the API" file live
try "write a file on main through the API" file main
exit 0
