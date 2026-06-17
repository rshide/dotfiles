#!/usr/bin/env zsh
# Install Homebrew if needed, then install CLI tools, apps, fonts, and uv tools.

set -euo pipefail

if ! command -v brew &>/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    if [ -x "/opt/homebrew/bin/brew" ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
fi

if ! command -v brew &>/dev/null; then
    echo "Failed to configure Homebrew in PATH. Please add Homebrew to your PATH manually."
    exit 1
fi

brew update

brew tap microsoft/mssql-release https://github.com/Microsoft/homebrew-mssql-release

packages=(
    gh
    git
    tree
    uv
    msodbcsql18
    mssql-tools18
)

casks=(
    visual-studio-code
    docker-desktop
    obsidian
    postman
    rectangle
    claude
    copilot-cli
    codex
    cmux
    font-source-code-pro
)

install_casks() {
    for cask in "$@"; do
        if ! brew install --cask "$cask"; then
            echo "Warning: failed to install cask: ${cask}"
            failed_casks+=("$cask")
        fi
    done
}

HOMEBREW_ACCEPT_EULA=Y brew install "${packages[@]}"
install_casks "${casks[@]}"
brew cleanup

uv_tools=(
    prek
    ruff
)

for tool in "${uv_tools[@]}"; do
    if uv tool list | grep -q "^${tool} "; then
        echo "${tool} is already installed. Skipping..."
    else
        echo "Installing ${tool}..."
        uv tool install "${tool}"
    fi
done
