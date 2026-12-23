#!/usr/bin/env bash
# File: guessinggame.sh
# Guess how many files are in the current directory.

function count_files {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

answer=$(count_files)

echo "How many files are in the current directory?"

while true
do
    echo "Type your guess and press Enter:"
    read -r guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a whole number."
    elif (( 10#$guess < answer ))
    then
        echo "Your guess is too low. Try again."
    elif (( 10#$guess > answer ))
    then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! You guessed correctly."
        break
    fi
done
