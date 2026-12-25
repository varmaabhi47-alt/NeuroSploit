#!/usr/bin/env bash
# Idempotent GitHub Codespaces bootstrap for NeuroSploit.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if ! command -v bash >/dev/null 2>&1; then
  echo "bash is required." >&2
  exit 1
fi

if [[ ! -f "$ROOT/setup.sh" ]]; then
  echo "Expected NeuroSploit setup.sh at repository root; refusing to download an unreviewed installer." >&2
  exit 1
fi

# Install CLI + web console. Skip OS package-manager changes; Codespaces already
# supplies a development toolchain, and this keeps bootstrap non-interactive.
bash "$ROOT/setup.sh" --web --yes --no-deps

if [[ -x "$HOME/.local/bin/neurosploit" ]]; then
  "$HOME/.local/bin/neurosploit" --version
else
  echo "NeuroSploit installer finished, but the CLI was not found at ~/.local/bin/neurosploit." >&2
  exit 1
fi

echo
echo "NeuroSploit is ready. Add NVIDIA_NIM_API_KEY as a Codespaces secret."
echo "Then open a new terminal and run: neurosploit"
