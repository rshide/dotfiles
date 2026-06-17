#!/usr/bin/env zsh
# Install VS Code extensions and copy user settings/keybindings.

set -euo pipefail

if [ -x "/opt/homebrew/bin/brew" ] && [[ ":$PATH:" != *":/opt/homebrew/bin:"* ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if ! command -v code &>/dev/null; then
    echo "VS Code CLI not found. Open VS Code and install the 'code' shell command, then rerun this script."
    exit 0
fi

extensions=(
    eamodio.gitlens
    mermaidchart.vscode-mermaid-chart
    ms-azuretools.vscode-docker
    ms-mssql.mssql
    ms-python.python
    charliermarsh.ruff
    GitHub.copilot
    GitHub.copilot-chat
    postman.postman-for-vscode
    esbenp.prettier-vscode
    foxundermoon.shell-format
    tamasfe.even-better-toml
    redhat.vscode-yaml
)

installed_extensions=$(code --list-extensions)

for extension in "${extensions[@]}"; do
    if echo "$installed_extensions" | grep -qi "^$extension$"; then
        echo "$extension is already installed. Skipping..."
    else
        echo "Installing $extension..."
        code --install-extension "$extension"
    fi
done

VSCODE_USER_SETTINGS_DIR="${HOME}/Library/Application Support/Code/User"
mkdir -p "$VSCODE_USER_SETTINGS_DIR"

if [ -f "${VSCODE_USER_SETTINGS_DIR}/settings.json" ]; then
    cp "${VSCODE_USER_SETTINGS_DIR}/settings.json" "${VSCODE_USER_SETTINGS_DIR}/settings.json.backup"
fi

if [ -f "${VSCODE_USER_SETTINGS_DIR}/keybindings.json" ]; then
    cp "${VSCODE_USER_SETTINGS_DIR}/keybindings.json" "${VSCODE_USER_SETTINGS_DIR}/keybindings.json.backup"
fi

cp "settings/VSCode-Settings.json" "${VSCODE_USER_SETTINGS_DIR}/settings.json"
cp "settings/VSCode-Keybindings.json" "${VSCODE_USER_SETTINGS_DIR}/keybindings.json"

echo "VS Code extensions, settings, and keybindings are configured."
