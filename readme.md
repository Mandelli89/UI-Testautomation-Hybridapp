# WebdriverIO + Appium (Docker-based Test Environment)

This repository contains an end-to-end test setup using WebdriverIO, Appium, Docker, and Allure reporter.
All test execution is intended to be run via Docker to ensure consistency across environments.

**Note:** Initially it is only possible to run tests on Android-devices, either using Windows or MacOS.
---

## Setup

### Required software (Windows host) (note: It should be the same requirements using MacOs Host.)

Install the following tools on your Windows machine:

- Node.js (make sure you have the latest version.)
- Docker Desktop ver.4.x (with Docker Compose enabled) https://www.docker.com/products/docker-desktop/
- Appium ver. 3.x
    ```Powershell
    npm install -g appium
    ```
- UIAutomator2
    ```Powershell
    appium driver install uiautomator2
    ```
- Allure CLI
    ```powershell
    npm install -g allure-commandline
    ```
- Android SDK: Easiest path is installing Android Studio, which:
    - Installs the SDK. (Android SDK Platform Tools, Android SDK Build Tools and choose API version needed.(Depends on which Android version your physical device has.))
    - Sets environment variables.
    - Provides Android device emulators.
- Set enviromentvariables in system variables for ANDROID_HOME.

```C:\Users\<username>\AppData\Local\Android\Sdk```

- Add path for platform-tools and build-tools in local enviromentvariables.

```C:\Users\<username>\AppData\Local\Android\Sdk\platform-tools```

```C:\Users\<username>\AppData\Local\Android\Sdk\build-tools\36.0.0```

---


## How to Run Tests

All test execution is done using Docker Compose.

## Before running the tests you have to:
**Note** Appium might want to start an install on the device you are testing on the first time.

**Note** You might need to run ```appium --allow-insecure=uiautomator2:chromedriver_autodownload``` the first time on a new testing device.

- Connect physical device with USB-cable. (With developer mode enabled.) The device/screen must be unlocked to run tests and preferable have enabled "screen always on".
- Install the application manually on your device. 
(Application **must** have debug mode enabled.)(**Remember** to uninstall older versions of the application first.)
- Make sure you have the set the correct parameters for the application in the .env-file in project root. 
- Start Appium server in a new terminal-tab.
    ```Powershell
    appium
    ```
- If testing on Corporate Device or Emulator in Android Studio, you need to start Appium with commando-below to allow Appium to download the correct chromedriver-version to handle webview elements.
    ```powershell
    appium --allow-insecure=uiautomator2:chromedriver_autodownload
    ```

- Build the Docker image (Only one time per user, but must be rebuilt if changes to the enviroment or testfiles has been done).

From the project root:

```Powershell
docker-compose build
```

***Note:*** Remember to periodically clean up old docker enviroments to free space and memory with:
```Powershell
docker system prune
```

### Run all tests

After Docker image is build, use following command to run all tests.

```Powershell
docker-compose up
```
When running tests on Corporate Device or Emulator in Android Studio:
```Powershell
$env:isCorporateDevice="true"; docker-compose up
```

This will:
- run all tests
- generates raw .json-files for Allure-report (take a look at the Allure section further down on how to open and use reports.)


---

### Run a specific test file

To run a single test file:

```Powershell
docker-compose run --rm wdio npx wdio run ./wdio.conf.ts --spec ./test/e2e/<testcase>.e2e.ts
```

When running tests on Corporate Device or Emulator in Android Studio:
```Powershell
$env:isCorporateDevice="true"; docker-compose run --rm wdio npx wdio run ./wdio.conf.ts --spec ./test/e2e/<testcase>.e2e.ts
```

Replace the --spec path with the test you want to run.

This will:
- Only runs the chosen test.
- Generates raw .json-files for Allure-reports (take a look at the Allure section further down on how to open and use reports.)

---

## Test Reports & Traceability

All test reporting is handled using Allure.
Allure creates raw .json-files for every time tests run which will make the finalized html-report full of results. (which can feel a bit cluttered)
---

### Allure Result Files

During test execution, Allure generates result files stored in project root:

```
./allure-results
```

This directory is mounted as a Docker volume, meaning:
- Files persist on the host machine.
- Files remain until manually removed.
- Multiple runs accumulate results unless cleaned.

If you want a testreport on that specific testrun, you need to clean old results **before** running tests:
```Powershell
rmdir /s /q allure-results
mkdir allure-results
```

---

### Generate Allure Report

After running tests, generate the HTML report:
```Powershell
allure generate allure-results --clean -o allure-report
```

This creates a static report in project root:
```
./allure-report
```

---

### Open Allure Report

To open the report:

**Automatically:**

```Powershell
allure open ./allure-report
```
This will start a local web server and open the report in your default browser.

**Manually:**
Navigate to:
```
./allure-report
```
and open the report manually.

---

## Traceability

Each test run produces a complete Allure report.

Reports can be:
- Archived.
- Uploaded to internal systems.
- Used as formal test execution evidence.

The allure-report folder is fully portable and self-contained.

## Improvements

- Improve this readme-file.
- Verify that the test enviroment is functioning on MacOs for Android-devices. (hopefully it should only be different commands adjusted for MacOS) update this readme-file with correct steps for MacOS.
- Make sure that the test enviroment is functioning on MacOS for iOS-devices. (Probably need a new dockerfile with the right dependencies for MacOS-only tools like XCode XCUITest and Webdriver Agent.)
- Write more testcases.
- Adjust testcases for the corporate devices. Especially langauge-change that restarts the application.
- Write script to automatically pre-set timestamps to the allure-reports.