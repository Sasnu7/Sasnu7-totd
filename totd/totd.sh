#!/bin/bash
tty -s || exit # Check if we have interactive shell

# Define the global paths
DIR="/opt/totd"
TIP_DIR="$DIR/tips"
INDEX_FILE="$HOME/.curtip"

# Load all .md files into an array
shopt -s nullglob
TIPS=("$TIP_DIR"/*.md)
NUMTIPS=${#TIPS[@]}

if [ "$NUMTIPS" -eq 0 ]; then
    echo "No flashcards found in $TIP_DIR."
    exit 0
fi

show_tip() {
    # Read current index from the .curtip file
    if [ -f "$INDEX_FILE" ]; then
        CURTIP=$(cat "$INDEX_FILE")
    else
        CURTIP=0
    fi

    # Reset if the index goes out of bounds
    if [ "$CURTIP" -ge "$NUMTIPS" ]; then
        CURTIP=0
    fi

    TIPFILE="${TIPS[$CURTIP]}"

    echo -e "\n================ TIP OF THE DAY ================"
    cat "$TIPFILE"
    echo -e "\n================================================"

    # Calculate the next tip using modulo math
    NEXT=$(( (CURTIP + 1) % NUMTIPS ))
    echo "$NEXT" > "$INDEX_FILE"
}

# Main loop to show tips and prompt the user
while true; do
    show_tip
    read -p "Would you like to see another tip? (y/n): " choice
    case "$choice" in
        y|Y ) continue ;;
        * ) break ;;
    esac
done
