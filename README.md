# Arduino Portable

This repository provides a wrapper to package the Arduino IDE into the PortableApps.com format.

## Overview

The setup allows for running the Arduino IDE portably without installing it on the host system, managing environment paths via PortableApps configuration.

## Project Structure

- `setup.bat`: The main setup script to configure the portable environment. It extracts the version from the Arduino executable and writes configuration details to `appinfo.ini`.
- `App/AppInfo/`: Contains PortableApps.com metadata and configuration files (`appinfo.ini`, icons).
- `App/AppInfo/Launcher/`: Contains `Arduino.ini` which sets environment variables (e.g., `_JAVA_OPTIONS`) to redirect the user home directory.
- `App/arduino/`: The directory where the official `arduino.exe` and its dependencies should be placed before running the setup.

## Setup Instructions

1. Download the ZIP version of the Arduino IDE from the official website.
2. Extract the contents of the ZIP file into the `App/arduino/` directory. Ensure `arduino.exe` is located at `App/arduino/arduino.exe`.
3. Run `setup.bat` as an Administrator. This script will:
   - Extract the version number from `arduino.exe`.
   - Generate `App/AppInfo/appinfo.ini` with the correct version details.
   - Set up the environment for portable usage.
4. Launch the application via the PortableApps.com launcher or directly if configured appropriately.
