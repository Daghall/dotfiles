#!/usr/bin/env bash

source ./scripts/bash_functions.sh

function check_success() {
  if [[ $1 -ne 0 ]]; then
    printf "(ERROR: %d)\n" $ec
  else
    printf "(done)\n"
  fi
}

for filename in \
  .bashrc \
  .bash_profile \
  .vimrc \
  .gitconfig \
  .gitconfig-bn \
  .git-hooks/pre-push \
  .tigrc \
  .inputrc \
  .glow.json \
  .vim/bundle/vimspector/configurations/macos/_all/vimspector.json \
  .vim/colors/daghall.vim \
  .config/ranger/rc.conf \
  .config/gh/config.yml \
  .config/gh/hosts.yml \
  .config/karabiner/karabiner.json \
  .config/bat/themes/daghall.tmTheme \
  .config/btop/btop.conf \
  .config/bettercmdtab/config.json \
  .claude/CLAUDE.md \
  scripts \
  bin \
; do

  if [[ "$filename" =~ / ]]; then
    dir="$HOME/$(dirname $filename)"
  else
    dir="$HOME"
  fi

  DEBUG_LOG "  Destination: ${dir/#$HOME/\~}/$(basename $filename)"

  if [[ ! -d "$dir" ]]; then
    printf "Creating directory %s " $dir
    mkdir -p "$dir"

    ec=$?
    check_success $ec
  fi


  if [[ ! -L "$HOME/$filename" ]]; then
    if [[ -f "$HOME/$filename" ]]; then
      printf "Warning! %s is a regular file!\n" $filename
    else
      printf "Linking %s " $filename
      ln -s $(pwd)/$filename ~/$filename 2>/dev/null

      ec=$?
      check_success $ec
    fi
  else
    printf "Skipping %s\n" $filename
  fi
done

# SSH config handling
if [[ ! -d ~/.ssh ]]; then
  echo "Creating SSH directory"
  mkdir ~/.ssh
  chmod 700 ~/.ssh
fi

if [[ ! -f ~/.ssh/config ]]; then
  echo "Creating SSH config file"
  touch ~/.ssh/config
  chmod 644 ~/.ssh/config
fi

INCLUDE_LINE="Include $(pwd)/.ssh/config"
if ! grep -Fxq "$INCLUDE_LINE" ~/.ssh/config; then
  echo "Adding SSH config include line"
  # Use vim to add the line to the end of the file, to make it POSIX compliant,
  # since it may lack a trailing newline. I'm looking at you, Colima...
  vim +":normal Go$INCLUDE_LINE" ~/.ssh/config +wq
else
  echo "Skipping SSH config"
fi
