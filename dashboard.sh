#!/bin/bash

	# Load external script
	source ./sysinfo.sh

	# Main menu loop
	while true; do
	echo "1. Check Weather"
	echo "2. View System Info"
	echo "3. View Network Info"
	echo "4. Exit"

	read -p "Choice: " choice

	# Logic for validating user input
	case $choice in
	1) ./weather.sh ;;
	2) basic_system_info ;;
	3) basic_network_info ;;
	4) echo "Goodbye, come back soon."
	 exit 0 
	;;
	*) echo "Invalid input, please enter a number between 1 and 4"
	;;
	esac

	read -p "Press Enter to continue..."

	echo ""
	done


