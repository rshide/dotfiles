#!/usr/bin/env zsh
# Generate a GitHub SSH key and configure ssh-agent integration.

set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: ./ssh.sh <email-address>"
    exit 1
fi

echo "Generating a new SSH key for GitHub..."

ssh-keygen -t ed25519 -C "$1" -f "$HOME/.ssh/ed25519"
eval "$(ssh-agent -s)"

touch "$HOME/.ssh/config"
cat >"$HOME/.ssh/config" <<EOF
Host *
 AddKeysToAgent yes
 IdentityFile ~/.ssh/ed25519
EOF

ssh-add --apple-use-keychain "$HOME/.ssh/ed25519"

echo "Run 'pbcopy < ~/.ssh/ed25519.pub' and paste that into GitHub."
