#!/usr/bin/env bash
set -euo pipefail

expected=(
  sources/astryx
  sources/bootstrap
  sources/everything-claude-code
  sources/andrej-karpathy-skills
  sources/ui-ux-pro-max-skill
  sources/taste-skill
)

for path in "${expected[@]}"; do
  configured_path=$(git config -f .gitmodules --get-regexp '^submodule\..*\.path$' |
    awk -v expected="$path" '$2 == expected { print $2 }')
  if [[ "$configured_path" != "$path" ]]; then
    echo "Missing submodule configuration for $path" >&2
    exit 1
  fi
  if ! git ls-files --stage -- "$path" | grep -q '^160000 '; then
    echo "Missing submodule gitlink for $path" >&2
    exit 1
  fi
  if [[ ! -d "$path" ]]; then
    echo "Submodule is not initialized: $path" >&2
    exit 1
  fi
done

if git submodule status --recursive | grep -Eq '^[-+U]'; then
  echo "A submodule is not at its recorded commit." >&2
  exit 1
fi

for path in \
  sources/astryx \
  sources/bootstrap \
  sources/everything-claude-code \
  sources/ui-ux-pro-max-skill \
  sources/taste-skill; do
  if [[ ! -f "$path/LICENSE" && ! -f "$path/LICENSE.md" ]]; then
    echo "Expected a license file in $path" >&2
    exit 1
  fi
done

if ! grep -Fq 'No license file was found' docs/sources.md; then
  echo "Document the unlicensed-source exception in docs/sources.md" >&2
  exit 1
fi

echo "Submodule references and license notes are valid."
