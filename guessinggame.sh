#!/bin/bash

function guess_game() {
  files=$(ls -1 | wc -l)
  while true; do
    echo "How many files are in the current directory?"
    read guess
    if [[ $guess -eq $files ]]; then
      echo "Congratulations! You guessed right."
      break
    elif [[ $guess -lt $files ]]; then
      echo "Your guess is too low."
    else
      echo "Your guess is too high."
    fi
  done
}

guess_game
