#!/bin/bash

if ! grep -q "bash_settings\.sh" ~/.bashrc
then
  echo "Appending bash_settings.sh tp ~/.bashrc..."
  echo " . `pwd`/bash_settings.sh" >> $HOME/.bashrc
fi

if ! grep -q "git-prompt.sh" ~/.bashrc
then
  echo "Appending git-prompt to ~/.bashrc..."
  echo ". `pwd`/git-prompt.sh" >> $HOME/.bash.rc
fi

if [ ! -f "$HOME/.zprofile"]
then
  ln -s "$HOME/.bashrc"
fi
