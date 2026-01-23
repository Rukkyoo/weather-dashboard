#!/bin/bash

# Function to display basic system information
basic_system_info() {
	echo "--- Basic System Info ---"
	echo "Date & Time: " $(date)
	echo "Username: " $(whoami)
	echo "Current Directory: " $(pwd)
	echo "Home Directory: " $(ls "$HOME")
	echo "Files in Current Dir: " $(ls | wc -l)
	echo "-----------------------"
	
}
# Function to display basic network information
basic_network_info() {
	echo " ---Network Info ---"
	echo "Hostname: " $(hostname)
	echo "Google IP:  $(nslookup google.com | grep 'Address: ' | tail -1 | awk '{print $2}')"
	echo "Internet Status: $(ping -c >/dev/null 1 google.com  && echo 'Connected' || echo 'Offline')"
	echo "-----------------------"
}