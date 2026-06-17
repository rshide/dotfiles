#!/usr/bin/env zsh
# Bootstrap this dotfiles repo: symlink config, install tools, and apply app settings.

set -euo pipefail

# Resolve the dotfiles directory from this script, so it works from any clone path.
dotfiledir="${0:A:h}"
files=(zshrc zprofile zprompt shared_prompt gitconfig aliases)

echo "Setting up dotfiles from ${dotfiledir}"
cd "${dotfiledir}"

backup() {
    local target="$1"

    if [[ -e "${target}" && ! -L "${target}" ]]; then
        mv "${target}" "${target}.backup"
        echo "Backed up ${target} to ${target}.backup"
    fi
}

for file in "${files[@]}"; do
    backup "${HOME}/.${file}"
    ln -sfn "${dotfiledir}/.${file}" "${HOME}/.${file}"
    echo "Linked ${HOME}/.${file}"
done

backup "$HOME/.ruff.toml"
ln -sfn "${dotfiledir}/settings/ruff.toml" "$HOME/.ruff.toml"
echo "Linked ${HOME}/.ruff.toml"

./brew.sh
./node.sh
./macOS.sh
./vscode.sh

exec zsh
