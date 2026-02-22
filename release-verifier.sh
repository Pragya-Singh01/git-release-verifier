#!/bin/bash

echo "Starting Git Release Verification..."

CURRENT_BRANCH=$(git branch --show-current)
echo "Current Branch: $CURRENT_BRANCH"

if [[ "$CURRENT_BRANCH" != "master" ]]; then
  echo "Not on release branch. Exiting."
  exit 1
fi

if [[ -n "$(git status --porcelain)" ]]; then
  echo "Working tree is not clean. Commit or stash changes first."
  exit 1
fi

echo "Working tree is clean."

LAST_TAG=$(git describe --tag --abbrev=0 2>/dev/null)

if [[ -z "$LAST_TAG" ]]; then
  echo "No previous release tag found."
  exit 1
fi

echo "Last release tag: $LAST_TAG"

echo "Changes since last release:"
git diff "$LAST_TAG"..HEAD

echo "Release verification complete."
exit 0
