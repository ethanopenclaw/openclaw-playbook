#!/bin/bash
# Deploy script for OpenClaw Playbook Landing Page
# Run this after authenticating with GitHub

cd /Users/e3n/.openclaw/workspace/BUSINESS_INFO_PRODUCT/landing-page

echo "🚀 Deploying OpenClaw Playbook Landing Page..."

# Check if authenticated
gh auth status > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "❌ Not authenticated with GitHub. Run: gh auth login"
    exit 1
fi

# Create repo if it doesn't exist
gh repo create openclaw-playbook-landing --public --source=. --push 2>/dev/null || echo "Repo may already exist, continuing..."

# Set remote and push
git remote add origin https://github.com/ethanopenclaw/openclaw-playbook-landing.git 2>/dev/null
git branch -M main
git push -u origin main

echo "✅ Pushed to GitHub!"

# Install Vercel CLI if needed
which vercel > /dev/null 2>&1 || npm i -g vercel

# Deploy to Vercel
vercel --prod

echo "🎉 Deployment complete!"