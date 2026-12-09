In VS Code (Windows): Open your User settings.json (Ctrl+Shift+P -> Preferences: Open User Settings (JSON)) and add:json
"dotfiles.repository": "your-github-username/dotfiles",
"dotfiles.targetPath": "~/dotfiles",
"dotfiles.installCommand": "install.sh"