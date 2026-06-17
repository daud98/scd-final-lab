#!/bin/bash

# 1. Variable Usage
WARNING_LIMIT=80

# 2. Function Usage
monitor_system() {
    echo "--- System Monitor ---"
    
    # Display current date and time
    echo "Current Date and Time: $(date)"
    
    echo ""
    # Display memory usage
    echo "Memory Usage:"
    free -m
    
    echo ""
    # Display disk usage
    echo "Disk Usage:"
    df -h
    
    echo ""
    # 3. Conditional Statement
    # We will check if the user is running the script as root (just as an example conditional)
    if [ "$EUID" -ne 0 ]; then
        echo "Note: Script is not running as root."
    else
        echo "Note: Script is running with administrator privileges."
    fi
}

# Call the function
monitor_system
