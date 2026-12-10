#!/usr/bin/env bash
# Calculate the next SemVer tag from Conventional Commits.
set -euo pipefail

last_tag() {
  # Accept existing v-prefixed releases and use bare SemVer for new tags.
  git describe --tags --abbrev=0 \
    --match '[0-9]*.[0-9]*.[0-9]*' \
    --match 'v[0-9]*.[0-9]*.[0-9]*' 2>/dev/null || echo 0.0.0
}

commits_since() {
  if git rev-parse --verify --quiet "refs/tags/$1" >/dev/null; then
    git log "$1..HEAD" --format='%s%n%b'
  else
    git log --format='%s%n%b'
  fi
}

bump_type() {
  local log
  log=$(cat)
  if grep -qE '^[a-z]+(\(.+\))?!:|^BREAKING CHANGE:' <<< "$log"; then
    echo major
  elif grep -qE '^feat(\(.+\))?:' <<< "$log"; then
    echo minor
  elif grep -qE '^fix(\(.+\))?:' <<< "$log"; then
    echo patch
  else
    echo none
  fi
}

next_version() {
  local major minor patch
  IFS=. read -r major minor patch <<< "${1#v}"
  case "$2" in
    major) echo "$((major + 1)).0.0" ;;
    minor) echo "$major.$((minor + 1)).0" ;;
    patch) echo "$major.$minor.$((patch + 1))" ;;
  esac
}

main() {
  local last type next
  last=$(last_tag)
  type=$(commits_since "$last" | bump_type)
  if [[ "$type" == none ]]; then
    echo "No feat, fix, or breaking change since $last."
    return 0
  fi

  next=$(next_version "$last" "$type")
  echo "Previous: $last. Next: $next ($type)."
  if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
    echo "next=$next" >> "$GITHUB_OUTPUT"
  fi
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  main "$@"
fi
