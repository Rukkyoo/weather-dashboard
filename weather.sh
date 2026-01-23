#!/bin/bash

	fetch_weather_data() {
	echo "Hello there!, enter a city name to view what the weather is like there"
	
	# Get City name
	read -p "Enter City: " city
	
	# Logic for validating city input
	while [ -z "$city"  ]; do
	read -p "Error, you did not provide a city to check it's weather condition. Please do so here: " city
	done

	echo "Fetching weather data for $city..."

	# Logic for fetching weather data and storing it in 'response' variable
	response=$(curl -s "https://wttr.in/${city}?format=j1")

	# Check if there is data in the response variable
	if [ -z "$response" ]; then
	echo "Some error occured and I couldn't get the weather data for $city, please try again"
	return
	fi
	
	# Parse weather data
  	city_name=$(echo "$response" | awk -F'"' '/"areaName"/ {getline; getline; print $4; exit}')
  	temperature=$(echo "$response" | awk -F'"' '/"temp_C"/ {print $4; exit}')
  	condition=$(echo "$response" | awk -F'"' '/"weatherDesc"/ {getline; getline; print $4; exit}')
  	humidity=$(echo "$response" | awk -F'"' '/"humidity"/ {print $4; exit}')
  	wind_speed=$(echo "$response" | awk -F'"' '/"windspeedKmph"/ {print $4; exit}')

	# Display weather data
  	echo "=== Weather Information ==="
  	echo "City: $city_name"
  	echo "Temperature: ${temperature}°C"
  	echo "Condition: $condition"
  	echo "Humidity: $humidity%"
  	echo "Wind Speed: $wind_speed km/h"
	}
	
	# Call function
	fetch_weather_data

	# Ask user if they want to check another city
	while true; do
	read -p "Check for another city? (y/n): " choice

	# Logic for validating user input
	case "$choice" in
	y|Y) fetch_weather_data ;;
	n|N) echo "Goodbye, come back soon."
	 exit 0 
	;;
	*) echo "Invalid input, please enter 'y' or 'n'" 
	;;
	esac
	echo ""
	done
