# Weather Dashboard

## Project Description

A bash-based dashboard application that provides real-time weather information and system statistics. This interactive tool integrates with the wttr.in API to fetch weather data and displays comprehensive system and network information. It serves as a command-line interface for quickly checking weather conditions and system status without leaving the terminal.

## Features

- **Weather Checking**: Interactive city input with validation and real-time weather data from the wttr.in API
- **System Information**: Display current date, time, username, and directory information
- **Network Status**: Check hostname, Google IP address, and internet connectivity
- **User-Friendly Menu**: Interactive dashboard with multiple options
- **Error Handling**: Robust validation and error messages for user inputs

## Setup Instructions

### Prerequisites

- Bash shell (version 4.0 or later)
- `curl` command-line tool for API requests
- `nslookup` for DNS queries
- `ping` for connectivity checks
- Linux/macOS or WSL on Windows

### Installation

1. Clone or download the repository:

   ```bash
   cd weather-dashboard
   ```

2. Make all scripts executable:
   ```bash
   chmod +x *.sh
   ```

## Usage Instructions

### Running the Main Dashboard

Execute the main dashboard to access all features:

```bash
./dashboard.sh
```

This will present an interactive menu with the following options:

- **Option 1**: Check Weather - Enter a city name to view current weather conditions
- **Option 2**: View System Info - Display basic system information
- **Option 3**: View Network Info - Check network status and connectivity
- **Option 4**: Exit - Close the application

### Individual Scripts

#### weather.sh

Get real-time weather information for any city:

```bash
./weather.sh
```

**How it works:**

- Prompts you to enter a city name
- Validates the input (non-empty)
- Fetches weather data from wttr.in API
- Displays temperature, weather condition, humidity, and wind speed
- Allows checking multiple cities without restarting

**Example Output:**

```
Hello there!, enter a city name to view what the weather is like there
Enter City: London
Fetching weather data for London...
=== Weather Information ===
City: London
Temperature: 8°C
Condition: Partly cloudy
Humidity: 65%
Wind Speed: 15 km/h
```

#### sysinfo.sh

View system and network information:

```bash
./sysinfo.sh
```

This script provides:

- Current date and time
- Current username
- Current and home directories
- Number of files in the current directory
- Hostname
- Google IP address
- Internet connectivity status (Connected/Offline)

**Example Output:**

```
--- Basic System Info ---
Date & Time: Thu Jan 23 10:30:45 UTC 2026
Username: michael
Current Directory: /home/michael/weather-dashboard
Home Directory: Desktop Documents Downloads ...
Files in Current Dir: 8
-----------------------

 ---Network Info ---
Hostname: michael-machine
Google IP: 142.251.41.14
Internet Status: Connected
-----------------------
```

#### dashboard.sh

The main interactive menu system:

```bash
./dashboard.sh
```

This script sources `sysinfo.sh` and provides an interactive menu for accessing all features. It handles navigation, displays options, and manages the application flow.

## Example Workflow

1. Start the dashboard:

   ```bash
   ./dashboard.sh
   ```

2. Check weather for a city (select option 1):

   ```
   1. Check Weather
   2. View System Info
   3. View Network Info
   4. Exit
   Choice: 1
   ```

3. Enter a city name when prompted

4. View results and choose to check another city or return to menu

5. Access system or network info as needed

6. Exit when done

## Challenges Faced

- **JSON Parsing**: Extracting nested fields from the weather API response required learning and using `awk` for proper data extraction
- **Input Validation**: Initial if-else validation only worked once; replaced with a while loop to continuously validate user input
- **Function Calls**: Initially forgot to call functions outside the function block, causing script failures
- **Pattern Matching**: Had to use pipe operators (y|Y) instead of parentheses (y/Y) for proper case matching
- **Ping Output Suppression**: Required special techniques to suppress ping output while capturing success/failure status
- **Function Sourcing**: Accessing functions from `sysinfo.sh` in `dashboard.sh` required proper sourcing with the `source` command