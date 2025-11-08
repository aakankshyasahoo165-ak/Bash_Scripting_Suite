#!/bin/bash
# ------------------------------------------
# 🧰 Maintenance Menu Script
# ------------------------------------------

while true; do
    clear
    echo "====================================="
    echo "  SYSTEM MAINTENANCE SUITE  "
    echo "====================================="
    echo "1. Backup Files"
    echo "2. Update & Cleanup System"
    echo "3. Monitor System Logs"
    echo "4. Exit"
    echo "-------------------------------------"
    read -p "Choose an option [1-4]: " choice

    case $choice in
        1)
            echo "Running backup script..."
            bash backup.sh
            ;;
        2)
            echo "Running update and cleanup..."
            bash update_cleanup.sh
            ;;
        3)
            echo "Running log monitoring..."
            bash log_monitor.sh
            ;;
        4)
            echo "Exiting the maintenance suite."
            break
            ;;
        *)
            echo "Invalid choice! Please select again."
            ;;
    esac
    echo ""
    read -p "Press Enter to return to the menu..."
done
