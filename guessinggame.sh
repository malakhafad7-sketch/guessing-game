
#!/bin/bash

# Guessing Game

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

play_game() {
    local actual=$(count_files)
    local guess

    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"

    while true
    do
        read -p "Enter your guess: " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid number."
        elif [ "$guess" -lt "$actual" ]; then
            echo "Too low! Try again."
        elif [ "$guess" -gt "$actual" ]; then
            echo "Too high! Try again."
        else
            echo "Congratulations! You guessed correctly!"
            break
        fi
    done
}

play_game
