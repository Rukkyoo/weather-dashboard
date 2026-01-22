# Weather Dashboard

## Project Description

Description coming soon...

**Features:**

The `weather.sh` script provides basic system information, including:

- Interactive city input with validation
- Real-time weather data from wttr.in API
- Parsed JSON response to extract key weather metrics
- Multiple city lookups without restarting

The `sysinfo.sh` script provides basic system information, including:

- Current date and time
- Username
- Current and home directories
- Number of files in the current directory
- Network information such as hostname, Google IP address, and internet connectivity status.

## Challenges Faced Thus Far

- Parsing the json data was an issue, 2 of the output fields needed from the json data were nested so getting there was a hassle. I ended up learning and using awk to parse.

- Validating the input for city for also difficult. I initially used an if-else statement and it worked just once if the user did not provide a valid input, if the user tried again the empty string would go through and the request would hit the API. I used a simple while loop to fix the issue.

- I forgot to call the "fetch_weather_data" function outside the function block so I was so confused after my script kept crashing.

- On the "Check for another city? (y/n)" code block, I initially used "y/Y)" and "n/N)" instead of "y|Y)" and "n|N)". It came with another round of script crashing.

- Suppressing the output of the internet status pinging and displaying a conditional statement based on the success or failure of the ping was an issue. It was resolved through some deep internet search.