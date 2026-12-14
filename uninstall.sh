#!/usr/bin/env bash
# uninstall.sh — remove AgentMujoKeeperTools. Does NOT touch Keeper data, login sessions or the pip package.
set -u
HOME_DIR="${1:-$HOME}"
[ "${1:-}" = "--home" ] && HOME_DIR="${2:-$HOME}"
rm -rf "$HOME_DIR/.config/opencode/skills/agentmujo-keeper-tools"
echo "removed (Keeper vault/sessions/pip package untouched)"
