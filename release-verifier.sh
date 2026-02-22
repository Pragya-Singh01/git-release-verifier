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
