#!/bin/bash

# GitHub Repository Setup Script
# This script helps you set up your GitHub repository

echo "🚀 GitHub Repository Setup Script"
echo "=================================="
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    exit 1
fi

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo "❌ Please run this script from the demo-app directory."
    exit 1
fi

echo "✅ Git is installed"
echo "✅ You're in the correct directory"
echo ""

# Get GitHub username
read -p "Enter your GitHub username: " github_username

if [ -z "$github_username" ]; then
    echo "❌ GitHub username is required."
    exit 1
fi

# Get repository name
read -p "Enter repository name (default: task-manager-demo): " repo_name
repo_name=${repo_name:-task-manager-demo}

echo ""
echo "📋 Repository Details:"
echo "   Username: $github_username"
echo "   Repository: $repo_name"
echo "   URL: https://github.com/$github_username/$repo_name"
echo ""

# Confirm
read -p "Continue? (y/n): " confirm
if [[ $confirm != [yY] ]]; then
    echo "❌ Setup cancelled."
    exit 1
fi

echo ""
echo "🔧 Setting up GitHub repository..."

# Add remote origin
echo "Adding remote origin..."
git remote add origin https://github.com/$github_username/$repo_name.git

# Set main branch
echo "Setting main branch..."
git branch -M main

# Push to GitHub
echo "Pushing to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 Success! Your repository is now live on GitHub!"
    echo ""
    echo "📌 Next steps:"
    echo "1. Visit: https://github.com/$github_username/$repo_name"
    echo "2. Enable GitHub Pages (optional):"
    echo "   - Go to Settings > Pages"
    echo "   - Select 'Deploy from a branch'"
    echo "   - Choose 'main' branch and '/' folder"
    echo ""
    echo "3. To deploy to GitHub Pages, run:"
    echo "   npm install --save-dev gh-pages"
    echo "   npm run deploy"
    echo ""
    echo "🔗 Repository URL: https://github.com/$github_username/$repo_name"
    echo "🌐 Live Demo (if Pages enabled): https://$github_username.github.io/$repo_name"
else
    echo ""
    echo "❌ Error pushing to GitHub. Please check:"
    echo "1. You have created the repository on GitHub"
    echo "2. You have the correct permissions"
    echo "3. Your GitHub credentials are configured"
fi
