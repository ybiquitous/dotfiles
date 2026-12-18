#!/usr/bin/env bash
set -euo pipefail

readonly BOILERPLATES=(macOS Emacs Tags)
IGNORE_FILES=$(gibo dump "${BOILERPLATES[@]}")
readonly IGNORE_FILES
readonly GITIGNORE_GLOBAL="${HOME}/.gitignore_global"

cat <<EOF >"${GITIGNORE_GLOBAL}.new"
${IGNORE_FILES}

### Custom

# Tern.el
.tern-*

# direnv
.envrc

# foreman / forego
.foreman
.forego

# Bundler
vendor/bundle/.bin/
vendor/bundle/ruby/

# Claude Code
.claude/settings.local.json

# Serena
.serena

# OpenCode
opencode.json

# RSpec
.rspec-local

# Git worktrees
.git-worktrees/
EOF

if [[ ! -f ${GITIGNORE_GLOBAL} ]]; then
  mv -v "${GITIGNORE_GLOBAL}.new" "${GITIGNORE_GLOBAL}"
  exit
fi

set +e
diff -u "${GITIGNORE_GLOBAL}" "${GITIGNORE_GLOBAL}.new"
diff_exit_code=$?
set -e
case $diff_exit_code in
  0)
    echo "No changes: ${GITIGNORE_GLOBAL}"
    ;;
  1)
    echo ""
    mv -v "${GITIGNORE_GLOBAL}.new" "${GITIGNORE_GLOBAL}"
    ;;
  *)
    exit $diff_exit_code
    ;;
esac
