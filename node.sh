#!/usr/bin/env zsh
# Install nvm-managed Node and global Node-based developer tools.

set -euo pipefail

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.5/install.sh | bash

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

nvm install node

npm install -g agent-browser
agent-browser install

echo "Run 'npx ctx7 setup' to install the Context7 CLI tool."
