#!/bin/bash

repoName=$1

while [ -z "$repoName" ]
do 
    echo "Provide a repository name"
    read -r -p "Repository Name: " repoName
done

# Initialize README
echo "# $repoName" > README.md

# Git setup
git init
git add .
git commit -m "First commit"

# Create GitHub repo via API
curl -H "Authorization: token $GITHUB_TOKEN" \
     -H "Accept: application/vnd.github+json" \
     https://api.github.com/user/repos \
     -d '{"name":"'"$repoName"'","private":false}'

echo "Repository '$repoName' created and first commit pushed."
