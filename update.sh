#!/usr/bin/env bash
set -euo pipefail

readonly BASEDIR="${HOME}/dotfiles"

"${BASEDIR}/update/brew.sh"
"${BASEDIR}/update/apt.sh"
"${BASEDIR}/update/zsh.sh"
"${BASEDIR}/update/fnm.sh"
"${BASEDIR}/update/npm.sh"
"${BASEDIR}/update/rbenv.sh"
"${BASEDIR}/update/gem.sh"
"${BASEDIR}/update/gibo.sh"
"${BASEDIR}/update/github.sh"
"${BASEDIR}/update/skills.sh"
