#!/bin/bash

# Function to count number of files
count_files() {
    echo $(ls -1 | wc -l)
}

# Function to handle guessing
play_game() {
    local actual=$(count_files)
    local guess=-1

    echo "Welcome to the Guessing Game!"
    echo "Guess how many files are in the current directory."

    while [[ $guess -ne $actual ]]
    do
        echo -n "Enter your guess: "
        read guess

        if [[ $guess -lt $actual ]]
        then
            echo "Too low! Try again."
        elif [[ $guess -gt $actual ]]
        then
            echo "Too high! Try again."
        else
            echo "Congratulations! You guessed it right 🎉"
        fi
    done
}

# Run the game
play_game