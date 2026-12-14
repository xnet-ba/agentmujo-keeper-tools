#!/usr/bin/env bash
# install.sh — install AgentMujoKeeperTools on ANY OpenCode agent. Idempotent.
# Usage: ./install.sh [--home DIR] | ./install.sh --check
# Does: copy skill -> skills dir. No secrets, no login, no MCP.
set -u
REPO="$(cd "$(dirname "$0")" && pwd)"

doctor() {
  local fail=0
  for c in python3 pip git; do
    if command -v "$c" >/dev/null; then echo "OK   $c"; else echo "MISS $c (required)"; fail=1; fi
  done
  return $fail
}
[ "${1:-}" = "--check" ] && { doctor; exit $?; }
doctor >/dev/null || { echo "missing requirements (--check for details)"; exit 1; }
HOME_DIR="${1:-$HOME}"
[ "${1:-}" = "--home" ] && HOME_DIR="${2:-$HOME}"
SKILLS_DIR="$HOME_DIR/.config/opencode/skills"

mkdir -p "$SKILLS_DIR/agentmujo-keeper-tools"
if [ -f "$SKILLS_DIR/agentmujo-keeper-tools/SKILL.md" ] && diff -q "$REPO/skills/agentmujo-keeper-tools/SKILL.md" "$SKILLS_DIR/agentmujo-keeper-tools/SKILL.md" >/dev/null; then
  echo "skip skill (identical)"
else
  cp "$REPO/skills/agentmujo-keeper-tools/SKILL.md" "$SKILLS_DIR/agentmujo-keeper-tools/SKILL.md" && echo "skill agentmujo-keeper-tools"
fi
echo "done. Next: pip install keepercommander && keeper --server EU login"
