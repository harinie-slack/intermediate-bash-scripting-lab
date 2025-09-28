#!/bin/bash

# Create a help function when the user runs the script with -h or --help
if [[ $1 == "-h" || $1 == "--help" ]]; then
    echo "This script displays system information based on user choices from 1-4"
    exit 0
fi

# A simple script to display system information based on user choice
echo "This script shows system information."

# Create a menu for user to choose from
function display_menu() {
    echo "1. Show system info"
    echo "2. Show disk usage"
    echo "3. Show current users"
    echo "4. Show top processes"
    echo "5. Exit"  
}

# While loop to keep the menu running until user chooses to exit or enters a valid option
while true; do
    display_menu

    # Prompt user for choice
    read -p "Enter your choice (1-5): " choice

    # Shows basic system info
    if [[ $choice -eq 1 ]]; then
        date
        echo "Operating System: $(uname -o)"
        echo "Hostname: $(hostname)"
        echo "Kernel Version: $(uname -v)"
        echo "Uptime: $(uptime -s)"

    # Shows disk usage
    elif [[ $choice -eq 2 ]]; then
        date
        echo "Disk Usage: "
        echo "---------------------------------------------------------------"
        df -h

    # Shows current users
    elif [[ $choice -eq 3 ]]; then
        date
        echo "Current users and their processes: "
        echo "-------------------------------------------------------------"
        who -a
    
    # Shows top 5 processes by CPU usage
    elif [[ $choice -eq 4 ]]; then
        date
        echo "Top 5 processes by CPU usage:"
        echo "---------------------------------------------"
        ps -eo pid,user,%cpu,comm,%mem | column -t

    # Exits the script
    elif [[ $choice -eq 5 ]]; then
        echo "Exiting the script"
        exit 
    else
        # Error for invalid choice
        echo "Invalid choice, run the script again and choose a valid option"
    fi 
done


