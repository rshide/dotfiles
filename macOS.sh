#!/usr/bin/env zsh
# Apply macOS preferences that are safe to rerun.

set -euo pipefail

###############################################################################
# Finder                                                                      #
###############################################################################

# Finder: show hidden files by default
defaults write com.apple.finder AppleShowAllFiles -bool true

# Finder: show path bar
defaults write com.apple.finder ShowPathbar -bool true

killall Finder || true
