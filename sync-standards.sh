#!/usr/bin/env bash

set -e

# ===== CONFIG =====

BASE_DIR="$(pwd)"

REPOS=(
  "../x402-commons"
  "../x402-java-client"
  "../x402-spring-boot-starter"
  "../x402-facilitator"
  "../x402-examples"
)

# ===== FUNCTIONS =====

copy_file() {
  local src=$1
  local dest=$2

  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
}

sync_repo() {
  local repo=$1

  echo "----------------------------------------"
  echo "Syncing $repo"
  echo "----------------------------------------"

  if [ ! -d "$repo" ]; then
    echo "Repo not found: $repo"
    return
  fi

  # Clean existing
  rm -rf "$repo/.ai"

  # Create structure
  mkdir -p "$repo/.ai/standards"
  mkdir -p "$repo/.ai/prompts"
  mkdir -p "$repo/.ai/context"
  mkdir -p "$repo/.ai/playbooks"

  # ===== STANDARDS =====
  for file in engineering/*.md; do
    copy_file "$file" "$repo/.ai/standards/$(basename "$file")"
  done

  # ===== PROMPTS =====
  for file in templates/prompt-files/*.md; do
    copy_file "$file" "$repo/.ai/prompts/$(basename "$file")"
  done

  # ===== ARCHITECTURE =====
  for file in architecture/*.md; do
    copy_file "$file" "$repo/.ai/context/$(basename "$file")"
  done

  # ===== PLAYBOOKS =====
  for file in agents/*.md; do
    copy_file "$file" "$repo/.ai/playbooks/$(basename "$file")"
  done
}

# ===== MAIN =====

for repo in "${REPOS[@]}"; do
  sync_repo "$repo"
done

echo "✅ Sync completed"