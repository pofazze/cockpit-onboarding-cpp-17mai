#!/bin/bash
set -e
cd ~/Desktop/onboarding-cpp-17mai
rm -rf .git
git init -q
git config user.email "rolento_gp@hotmail.com"
git config user.name "pofazze"
git add -A
git commit -qm "cockpit"
gh repo create cockpit-onboarding-cpp-17mai --public --source=. --remote=origin --push -d "Cockpit Onboarding CPP"
sleep 3
gh api -X POST "repos/pofazze/cockpit-onboarding-cpp-17mai/pages" -f "source[branch]=main" -f "source[path]=/" || true
echo ""
echo "================================================"
echo "URL: https://pofazze.github.io/cockpit-onboarding-cpp-17mai/"
echo "================================================"
