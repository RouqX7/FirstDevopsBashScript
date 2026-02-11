#!/bin/bash
set -euo pipefail

repoName=$1

while [ -z "$repoName" ]; do
    read -r -p "Repository Name: " repoName
done

# Initialize README
echo "# $repoName" > README.md

# Git setup
git init
git add .
git commit -m "First commit"

# Create GitHub repo via API and get HTTPS URL
GIT_URL=$(curl -s -H "Authorization: token $GITHUB_TOKEN" \
     -H "Accept: application/vnd.github+json" \
     https://api.github.com/user/repos \
     -d '{"name":"'"$repoName"'","private":false}' | jq -r .clone_url)

# Add remote, rename branch, and push
git branch -M main
git remote add origin "$GIT_URL"
git push -u origin main

echo "Repository '$repoName' created and first commit pushed to $GIT_URL."
