#!/data/data/com.termux/files/usr/bin/bash
echo "🚀 Subiendo proyecto a GitHub"
if ! command -v git &> /dev/null; then
  pkg update -y && pkg install git -y
fi
read -p "👤 Usuario Git: " GIT_NAME
git config --global user.name "$GIT_NAME"
read -p "📧 Email Git: " GIT_EMAIL
git config --global user.email "$GIT_EMAIL"
PROJECT_DIR=$(pwd)
git config --global --add safe.directory "$PROJECT_DIR"
if [ ! -d ".git" ]; then git init; fi
read -p "🌐 URL del repo: " GITHUB_URL
if git remote | grep origin &> /dev/null; then git remote remove origin; fi
git remote add origin "$GITHUB_URL"
if [ ! -f ".gitignore" ]; then
cat <<EOL > .gitignore
.gradle/
/build/
/local.properties
*.keystore
*.jks
.idea/
*.iml
.vscode/
.DS_Store
Thumbs.db
app/build/
*.apk
*.aab
*.log
*.tmp
EOL
fi
find . -type f -size +100M > big_files.txt
if [ -s big_files.txt ]; then
  while IFS= read -r file; do
    echo "$file" >> .gitignore
    git rm --cached "$file" 2>/dev/null
  done < big_files.txt
  rm big_files.txt
fi
git add .
read -p "📝 Mensaje de commit: " COMMIT_MSG
if [ -z "$COMMIT_MSG" ]; then COMMIT_MSG="Subida inicial"; fi
git commit -m "$COMMIT_MSG"
git branch -M main
git push -u origin main
echo "✅ Listo"
