#!/bin/bash
# PLAYBEAT LEADPULSE v3 - Push to GitHub
# Repo: https://github.com/uzzirulzz-cyber/Playbeatpulselead
echo "=== PLAYBEAT LEADPULSE v3 - GitHub Push ==="
git init
git add .
git commit -m "PLAYBEAT LEADPULSE v3 - Super Admin admin@playbeat.live / playbeat1122 + 4 seats + router + calling + landing as per images + Neon DB" || echo "Commit exists"
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/uzzirulzz-cyber/Playbeatpulselead.git
git push -u origin main --force
