#!/usr/bin/env bash
# Builds nothing: it ships this folder to GitHub and Netlify.
# Run from Terminal:  bash deploy.sh
set -euo pipefail
cd "$(dirname "$0")"

NAME="pitzui-mesira"
CANON="https://pitzui-mesira.netlify.app/"
NETLIFY="npx --yes netlify-cli"

say() { printf '\n\033[1m%s\033[0m\n' "$1"; }

# 0. Preflight: fail fast with the fix, never prompt
command -v gh >/dev/null || { echo "GitHub CLI missing. Install: brew install gh, then: gh auth login"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "GitHub CLI not logged in. Run: gh auth login --web"; exit 1; }
$NETLIFY api getCurrentUser >/dev/null 2>&1 || { echo "Netlify CLI not logged in. Run: npx netlify-cli login"; exit 1; }
[ -f index.html ] || { echo "index.html not found next to deploy.sh"; exit 1; }
if ls -a | grep -q '^\.env'; then echo "Refusing: a .env file is in this folder."; exit 1; fi

# 1. Git repo on main
say "1/5 git"
[ -d .git ] || git init -b main >/dev/null
git add -A
git diff --cached --quiet || git commit -m "Landing page: delivery-delay compensation" >/dev/null || { echo "git commit failed. If git asks who you are, run: git config --global user.name \"Your Name\" && git config --global user.email you@example.com"; exit 1; }

# 2. GitHub repo (public), push
say "2/5 GitHub"
REPO="$NAME"
if ! git remote get-url origin >/dev/null 2>&1; then
  if ! gh repo create "$REPO" --public --source=. --push --description "Landing page: פיצוי על איחור במסירת דירה" ; then
    REPO="$NAME-$(date +%s | tail -c 5)"
    gh repo create "$REPO" --public --source=. --push
  fi
else
  git push -u origin main
fi

# 3. Netlify site
say "3/5 Netlify site"
SLUG=$($NETLIFY api listAccountsForUser 2>/dev/null | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{const a=JSON.parse(s);console.log((a[0]||{}).slug||"")})')
[ -n "$SLUG" ] || { echo "Could not read your Netlify account slug."; exit 1; }
SITE="$NAME"
if [ ! -f .netlify/state.json ]; then
  if ! $NETLIFY sites:create --name "$SITE" --account-slug "$SLUG"; then
    SITE="$NAME-$(date +%s | tail -c 5)"
    $NETLIFY sites:create --name "$SITE" --account-slug "$SLUG"
  fi
fi

# 4. If the name changed, point canonical/OG at the real address and push again
if [ "$SITE" != "$NAME" ]; then
  say "4/5 updating canonical URL to $SITE"
  sed -i '' "s#$CANON#https://$SITE.netlify.app/#g" index.html
  git add index.html && git commit -m "Point canonical URL at $SITE.netlify.app" >/dev/null && git push
else
  say "4/5 canonical URL already correct"
fi

# 5. Production deploy
say "5/5 deploy"
$NETLIFY deploy --dir=. --prod

say "Done."
echo "Site:   https://$SITE.netlify.app"
echo "GitHub: $(gh repo view --json url -q .url)"
echo
echo "One manual step for the lead forms: Netlify dashboard > your site > Forms > Enable form detection,"
echo "then run:  npx netlify-cli deploy --dir=. --prod   (form submissions then appear under Forms)."
