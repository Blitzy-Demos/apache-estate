#!/usr/bin/env bash
#
# Assemble the estate collection repository.
#
#   1. fork the twelve estate repos into Blitzy-Demos
#   2. add each fork as a submodule of the parent, with a tracking branch
#   3. pin each submodule to its release tag from PINS.md
#   4. commit the pointers
#
# Run from inside a clone of github.com/Blitzy-Demos/estate.
#
# Stages are separate on purpose. Forking 19.8M lines is not instant and gh
# returns before GitHub finishes copying, so verify between stages.
#
#   ./assemble.sh fork      # stage 1, writes to GitHub
#   ./assemble.sh verify    # confirm all twelve forks exist and are non-empty
#   ./assemble.sh add       # stages 2 and 3, local
#   ./assemble.sh check     # confirm every submodule sits at its pinned tag
#
set -euo pipefail

ORG="Blitzy-Demos"

# repo <TAB> tracking branch <TAB> pinned tag
REPOS=$(cat <<'EOF'
ofbiz-framework	trunk	release24.09.05
fineract	develop	1.14.0
kafka	trunk	4.1.1
camel	main	camel-4.14.0
solr	main	releases/solr/9.10.0
james-project	master	james-project-3.9.0
unomi	master	unomi-root-3.0.0
syncope	master	syncope-4.0.2
druid	master	druid-34.0.0
superset	master	5.0.0
guacamole-client	main	1.5.4
guacamole-server	main	1.5.4
EOF
)

each() { printf '%s\n' "$REPOS" | while IFS=$'\t' read -r name branch tag; do "$1" "$name" "$branch" "$tag"; done; }

do_fork() {
  echo "fork  apache/$1 -> $ORG/$1"
  gh repo fork "apache/$1" --org "$ORG" --clone=false 2>&1 | sed 's/^/      /' || true
}

do_verify() {
  local n
  n=$(gh api "repos/$ORG/$1" --jq '.size' 2>/dev/null || echo "MISSING")
  if [ "$n" = "MISSING" ]; then
    echo "MISSING  $ORG/$1"
  elif [ "$n" -lt 1000 ]; then
    echo "EMPTY?   $ORG/$1  (${n} KB — fork may still be copying)"
  else
    echo "ok       $ORG/$1  (${n} KB)"
  fi
}

do_add() {
  local name="$1" branch="$2" tag="$3"
  echo "add   $name @ $tag  (tracking $branch)"
  # Absolute HTTPS, never SSH: Blitzy reads .gitmodules and cannot resolve SSH URLs.
  if [ ! -d "$name/.git" ] && [ ! -f "$name/.git" ]; then
    git submodule add -b "$branch" "https://github.com/$ORG/$name.git" "$name"
  fi
  git -C "$name" fetch --tags --quiet origin
  git -C "$name" checkout --quiet "refs/tags/$tag"
  git add "$name"
}

do_check() {
  local name="$1" tag="$3"
  local at
  at=$(git -C "$name" describe --tags --exact-match 2>/dev/null || git -C "$name" rev-parse --short HEAD)
  if [ "$at" = "$tag" ]; then
    echo "ok       $name  $at"
  else
    echo "WRONG    $name  at $at, expected $tag"
  fi
}

case "${1:-}" in
  fork)   each do_fork ;;
  verify) each do_verify ;;
  add)
    each do_add
    git submodule update --init --recursive
    git add .gitmodules
    echo
    echo "Staged. Review .gitmodules, then:"
    echo "  git commit -m 'chore: assemble estate at twelve pinned submodules'"
    echo "  git push"
    echo "Then re-sync the project in Blitzy and confirm submodule files appear in the Technical Specification."
    ;;
  check)  each do_check ;;
  *)
    echo "usage: $0 {fork|verify|add|check}" >&2
    exit 2 ;;
esac
