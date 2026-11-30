#!/usr/bin/env bash
set -euo pipefail

readonly zsh_dir="${HOME}/.zsh"

echo
echo "Updating zsh plugins..."

for dir in "${zsh_dir}"/*/; do
  [[ -d "${dir}/.git" ]] || continue

  name="$(basename "${dir}")"
  before="$(git -C "${dir}" rev-parse --short HEAD)"
  git -C "${dir}" pull --quiet
  after="$(git -C "${dir}" rev-parse --short HEAD)"

  if [[ "${before}" == "${after}" ]]; then
    echo "${name}: already up to date (${after})"
    continue
  fi

  remote="$(git -C "${dir}" config --get remote.origin.url)"
  remote="${remote%.git}"

  echo "${name}: updated ${before} to ${after} (ref: ${remote}/compare/${before}...${after})"
done

echo
echo "Successfully updated zsh plugins"
