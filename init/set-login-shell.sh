#!/usr/bin/env bash

set -euo pipefail

login_shell="$(brew --prefix)/bin/bash"
account="$(id -un)"

if [[ ! -x "$login_shell" ]]; then
	printf 'Homebrew Bash is missing at %s. Run brew install bash first.\n' "$login_shell" >&2
	exit 1
fi

if ! grep -Fxq "$login_shell" /etc/shells; then
	printf '%s\n' "$login_shell" | sudo tee -a /etc/shells >/dev/null
fi

current_shell="$(dscl . -read "/Users/$account" UserShell)"
if [[ "$current_shell" != "UserShell: $login_shell" ]]; then
	sudo /usr/bin/chsh -s "$login_shell" "$account"
fi
