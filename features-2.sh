#!/bin/bash
#====================================================
# Feature 2: User Input
# Project: Linux Command Manager
# By: Preetinder
# Purpose: Get and validate the user's menu selection
#====================================================

while true
do
    echo
    echo "===== Linux Command Manager ====="
    echo "1. Create a File"
    echo "2. Create a Directory"
    echo "3. View Files and Directories"
    echo "4. Copy a File"
    echo "5. Move or Rename a File"
    echo "6. Delete a File"
    echo "7. Search for a File"
    echo "8. View File Contents"
    echo "9. View Current Directory"
    echo "10. Recycle Bin"
    echo "11. Exit"
    echo

    echo "Please select an option from the menu (1-11):"
    read -r choice || break

    if [ -z "$choice" ]; then
        echo "Error: You did not enter a selection."
        echo "Please enter a number between 1 and 11."
        continue
    fi

    case "$choice" in
        *[!0-9]*)
            echo "Error: Invalid input. Please enter numbers only."
            continue
            ;;
    esac

    case "$choice" in
        1)
            echo "You selected: Create a File"
            createFile
            ;;
        2)
            echo "You selected: Create a Directory"
            createDirectory
            ;;
        3)
            echo "You selected: View Files and Directories"
            viewFiles
            ;;
        4)
            echo "You selected: Copy a File"
            copyFile
            ;;
        5)
            echo "You selected: Move or Rename a File"
            moveFile
            ;;
        6)
            echo "You selected: Delete a File"
            deleteFile
            ;;
        7)
            echo "You selected: Search for a File"
            searchFile
            ;;
        8)
            echo "You selected: View File Contents"
            viewContents
            ;;
        9)
            echo "You selected: View Current Directory"
            viewDirectory
            ;;
        10)
            echo "You selected: Recycle Bin"
            recycleBin
            ;;
        11)
            echo "Thank you for using Linux Command Manager."
            break
            ;;
        *)
            echo "Error: Invalid menu option."
            echo "Please choose a number from 1 to 11."
            ;;
    esac
done
