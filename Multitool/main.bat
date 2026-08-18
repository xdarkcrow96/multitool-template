@echo off
chcp 65001 >nul
title MULTITOOL - TEMPLATE
color 07
setlocal


:: ==================================================
:: APPLICATION CONFIGURATION
:: ==================================================
::
:: EDIT THIS SECTION TO ADD YOUR PROGRAMS.
::
:: Each application uses two pieces of data:
::
:: NAME = The name that will appear in the menu.
:: PATH = The location of the .exe file.
::
:: Example:
::
:: set "GAME1_NAME=My Game"
:: set "GAME1_PATH=C:\Path\MyGame.exe"
::
:: You can also use links or protocols:
::
:: set "GAME1_PATH=steam://..."
:: set "INTERNET1_PATH=https://..."
::
:: If you leave NAME and PATH empty, that option will
:: remain available to configure later.
:: ==================================================


:: ==================================================
:: GAMES
:: ==================================================

set "GAME1_NAME="
set "GAME1_PATH="

set "GAME2_NAME="
set "GAME2_PATH="

set "GAME3_NAME="
set "GAME3_PATH="

set "GAME4_NAME="
set "GAME4_PATH="


:: ==================================================
:: WORK TOOLS
:: ==================================================

set "WORK1_NAME="
set "WORK1_PATH="

set "WORK2_NAME="
set "WORK2_PATH="

set "WORK3_NAME="
set "WORK3_PATH="

set "WORK4_NAME="
set "WORK4_PATH="

set "WORK5_NAME="
set "WORK5_PATH="


:: ==================================================
:: INTERNET AND COMMUNICATION
:: ==================================================

set "INTERNET1_NAME="
set "INTERNET1_PATH="

set "INTERNET2_NAME="
set "INTERNET2_PATH="

set "INTERNET3_NAME="
set "INTERNET3_PATH="



:: ==================================================
:: MAIN MENU
:: ==================================================

:menu
cls
echo.
echo                         MULTITOOL - TEMPLATE
echo.
echo ██▄  ▄██ ██  ██ ██    ██████ ██ ██████ ▄████▄ ▄████▄ ██             ██████ ██████ ██▄  ▄██ █████▄ ██     ▄████▄ ██████ ██████
echo ██ ▀▀ ██ ██  ██ ██      ██   ██   ██   ██  ██ ██  ██ ██       ▄▄▄     ██   ██▄▄   ██ ▀▀ ██ ██▄▄█▀ ██     ██▄▄██   ██   ██▄▄
echo ██    ██ ▀████▀ ██████  ██   ██   ██   ▀████▀ ▀████▀ ██████           ██   ██▄▄▄▄ ██    ██ ██     ██████ ██  ██   ██   ██▄▄▄▄
echo.
echo ==================================================
echo                  M U L T I T O O L
echo ==================================================
echo.
echo  [1] GAMES
echo  [2] WORK TOOLS
echo  [3] INTERNET AND COMMUNICATION
echo  [4] TEXT FILES
echo  [5] ANTIVIRUS
echo.
echo  [0] EXIT
echo.
echo ==================================================
echo.

set /p "option=Select an option: "

if "%option%"=="1" goto games
if "%option%"=="2" goto work
if "%option%"=="3" goto internet
if "%option%"=="4" goto textFiles
if "%option%"=="5" goto antivirus
if "%option%"=="0" goto exitTool

goto menu



:: ==================================================
:: GAMES
:: ==================================================
::
:: To add a game:
::
:: 1. Go to APPLICATION CONFIGURATION.
:: 2. Enter its name in GAME1_NAME.
:: 3. Enter its path in GAME1_PATH.
::
:: You can repeat this with GAME2, GAME3 and GAME4.
:: ==================================================

:games
cls
echo.
echo ==================================================
echo                      G A M E S
echo ==================================================
echo.

if defined GAME1_NAME (
    echo  [1] %GAME1_NAME%
) else (
    echo  [1] NOT CONFIGURED
)

if defined GAME2_NAME (
    echo  [2] %GAME2_NAME%
) else (
    echo  [2] NOT CONFIGURED
)

if defined GAME3_NAME (
    echo  [3] %GAME3_NAME%
) else (
    echo  [3] NOT CONFIGURED
)

if defined GAME4_NAME (
    echo  [4] %GAME4_NAME%
) else (
    echo  [4] NOT CONFIGURED
)

echo.
echo  [0] Back
echo.
echo ==================================================
echo.

set /p "option=Select an option: "

if "%option%"=="1" call :openApplication "%GAME1_NAME%" "%GAME1_PATH%" games
if "%option%"=="2" call :openApplication "%GAME2_NAME%" "%GAME2_PATH%" games
if "%option%"=="3" call :openApplication "%GAME3_NAME%" "%GAME3_PATH%" games
if "%option%"=="4" call :openApplication "%GAME4_NAME%" "%GAME4_PATH%" games
if "%option%"=="0" goto menu

goto games



:: ==================================================
:: WORK TOOLS
:: ==================================================
::
:: These options can be used for any
:: work-related program.
::
:: You only need to modify:
::
:: WORK1_NAME
:: WORK1_PATH
::
:: and repeat this with the remaining slots.
:: ==================================================

:work
cls
echo.
echo ==================================================
echo                    WORK TOOLS
echo ==================================================
echo.

if defined WORK1_NAME (
    echo  [1] %WORK1_NAME%
) else (
    echo  [1] NOT CONFIGURED
)

if defined WORK2_NAME (
    echo  [2] %WORK2_NAME%
) else (
    echo  [2] NOT CONFIGURED
)

if defined WORK3_NAME (
    echo  [3] %WORK3_NAME%
) else (
    echo  [3] NOT CONFIGURED
)

if defined WORK4_NAME (
    echo  [4] %WORK4_NAME%
) else (
    echo  [4] NOT CONFIGURED
)

if defined WORK5_NAME (
    echo  [5] %WORK5_NAME%
) else (
    echo  [5] NOT CONFIGURED
)

echo.
echo  [0] Back
echo.
echo ==================================================
echo.

set /p "option=Select an option: "

if "%option%"=="1" call :openApplication "%WORK1_NAME%" "%WORK1_PATH%" work
if "%option%"=="2" call :openApplication "%WORK2_NAME%" "%WORK2_PATH%" work
if "%option%"=="3" call :openApplication "%WORK3_NAME%" "%WORK3_PATH%" work
if "%option%"=="4" call :openApplication "%WORK4_NAME%" "%WORK4_PATH%" work
if "%option%"=="5" call :openApplication "%WORK5_NAME%" "%WORK5_PATH%" work
if "%option%"=="0" goto menu

goto work



:: ==================================================
:: INTERNET AND COMMUNICATION
:: ==================================================
::
:: Here you can add web browsers, chat programs,
:: email clients, social media apps, or any other application.
::
:: Example:
::
:: set "INTERNET1_NAME=Name"
:: set "INTERNET1_PATH=C:\Path\Program.exe"
::
:: ==================================================

:internet
cls
echo.
echo ==================================================
echo             INTERNET AND COMMUNICATION
echo ==================================================
echo.

if defined INTERNET1_NAME (
    echo  [1] %INTERNET1_NAME%
) else (
    echo  [1] NOT CONFIGURED
)

if defined INTERNET2_NAME (
    echo  [2] %INTERNET2_NAME%
) else (
    echo  [2] NOT CONFIGURED
)

if defined INTERNET3_NAME (
    echo  [3] %INTERNET3_NAME%
) else (
    echo  [3] NOT CONFIGURED
)

echo.
echo  [0] Back
echo.
echo ==================================================
echo.

set /p "option=Select an option: "

if "%option%"=="1" call :openApplication "%INTERNET1_NAME%" "%INTERNET1_PATH%" internet
if "%option%"=="2" call :openApplication "%INTERNET2_NAME%" "%INTERNET2_PATH%" internet
if "%option%"=="3" call :openApplication "%INTERNET3_NAME%" "%INTERNET3_PATH%" internet
if "%option%"=="0" goto menu

goto internet



:: ==================================================
:: FUNCTION TO OPEN APPLICATIONS
:: ==================================================
::
:: YOU DO NOT NEED TO MODIFY THIS PART.
::
:: This function receives:
::
:: 1. Application name.
:: 2. Application path.
:: 3. Menu it should return to.
::
:: It can open:
::
:: - .exe files
:: - Shortcuts
:: - Web links
:: - Protocols such as steam://
::
:: ==================================================

:openApplication

set "APP_NAME=%~1"
set "APP_PATH=%~2"
set "APP_RETURN=%~3"

cls
echo.

if not defined APP_NAME (
    echo ==================================================
    echo               OPTION NOT CONFIGURED
    echo ==================================================
    echo.
    echo This option does not have an application yet.
    echo.
    echo Edit the APPLICATION CONFIGURATION section
    echo at the beginning of the file.
    echo.
    pause
    goto %APP_RETURN%
)

if not defined APP_PATH (
    echo ==================================================
    echo                  PATH NOT DEFINED
    echo ==================================================
    echo.
    echo The application "%APP_NAME%" has a name,
    echo but it does not have a configured path.
    echo.
    pause
    goto %APP_RETURN%
)

echo ==================================================
echo                    OPENING
echo ==================================================
echo.
echo %APP_NAME%
echo.


:: --------------------------------------------------
:: Detect web links
:: --------------------------------------------------

echo %APP_PATH% | findstr /i /b "http:// https://" >nul

if not errorlevel 1 (
    start "" "%APP_PATH%"
    timeout /t 1 >nul
    goto %APP_RETURN%
)


:: --------------------------------------------------
:: Detect special protocols
:: --------------------------------------------------

echo %APP_PATH% | findstr /i "://" >nul

if not errorlevel 1 (
    start "" "%APP_PATH%"
    timeout /t 1 >nul
    goto %APP_RETURN%
)


:: --------------------------------------------------
:: Open a normal file or program
:: --------------------------------------------------

if exist "%APP_PATH%" (
    start "" "%APP_PATH%"
    timeout /t 1 >nul
    goto %APP_RETURN%
)

echo.
echo ==================================================
echo                     ERROR
echo ==================================================
echo.
echo Could not find:
echo.
echo %APP_PATH%
echo.
echo Check that the path is correct.
echo.
pause

goto %APP_RETURN%



:: ==================================================
:: TEXT FILES
:: ==================================================

:textFiles
cls
echo.
echo ==================================================
echo                    TEXT FILES
echo ==================================================
echo.
echo  [1] Search for .TXT files
echo  [2] Search for text inside .TXT files
echo.
echo  [0] Back
echo.
echo ==================================================
echo.

set /p "option=Select an option: "

if "%option%"=="1" goto searchTxt
if "%option%"=="2" goto searchContent
if "%option%"=="0" goto menu

goto textFiles



:: ==================================================
:: SEARCH FOR .TXT FILES
:: ==================================================

:searchTxt
cls
echo.
echo ==================================================
echo                SEARCH FOR .TXT FILES
echo ==================================================
echo.
echo Enter the folder where you want to search.
echo.
echo Examples:
echo.
echo C:\
echo C:\Users
echo C:\Users\YourUser\Documents
echo D:\
echo.
echo ==================================================
echo.

set "TXT_PATH="
set /p "TXT_PATH=Path: "

if not defined TXT_PATH goto textFiles

if not exist "%TXT_PATH%" (
    echo.
    echo The specified path does not exist.
    echo.
    pause
    goto textFiles
)

cls
echo.
echo Searching for .TXT files...
echo.
echo Path: %TXT_PATH%
echo.
echo ==================================================
echo.

powershell -NoProfile -Command "Get-ChildItem -LiteralPath $env:TXT_PATH -Filter '*.txt' -File -Recurse -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName"

echo.
echo ==================================================
echo.
echo Search completed.
echo.
pause
goto textFiles



:: ==================================================
:: SEARCH FOR TEXT INSIDE FILES
:: ==================================================

:searchContent
cls
echo.
echo ==================================================
echo               SEARCH TEXT IN FILES
echo ==================================================
echo.

set "TXT_PATH="
set "SEARCH_TEXT="

set /p "TXT_PATH=Path to search: "

if not defined TXT_PATH goto textFiles

if not exist "%TXT_PATH%" (
    echo.
    echo The specified path does not exist.
    echo.
    pause
    goto textFiles
)

echo.
set /p "SEARCH_TEXT=Text you want to find: "

if not defined SEARCH_TEXT goto textFiles

cls
echo.
echo Searching for "%SEARCH_TEXT%"...
echo.

powershell -NoProfile -Command "Get-ChildItem -LiteralPath $env:TXT_PATH -Filter '*.txt' -File -Recurse -ErrorAction SilentlyContinue | Select-String -SimpleMatch $env:SEARCH_TEXT -ErrorAction SilentlyContinue | Select-Object Path,LineNumber,Line | Format-Table -AutoSize"

echo.
echo Search completed.
echo.
pause
goto textFiles



:: ==================================================
:: ANTIVIRUS
:: ==================================================

:antivirus
cls
echo.
echo ==================================================
echo                    ANTIVIRUS
echo ==================================================
echo.
echo  MICROSOFT DEFENDER
echo.
echo  [1] Quick scan
echo  [2] Full scan
echo  [3] Scan a folder
echo  [4] Update antivirus
echo  [5] View detected threats
echo  [6] Remove active threats
echo.
echo  [0] Back
echo.
echo ==================================================
echo.

set /p "option=Select an option: "

if "%option%"=="1" goto quickScan
if "%option%"=="2" goto fullScan
if "%option%"=="3" goto scanFolder
if "%option%"=="4" goto updateDefender
if "%option%"=="5" goto threats
if "%option%"=="6" goto removeThreats
if "%option%"=="0" goto menu

goto antivirus



:: ==================================================
:: QUICK SCAN
:: ==================================================

:quickScan
cls
echo.
echo ==================================================
echo                    QUICK SCAN
echo ==================================================
echo.
echo Starting Microsoft Defender...
echo.

powershell -NoProfile -Command "Start-MpScan -ScanType QuickScan"

echo.
echo Scan completed.
echo.
pause
goto antivirus



:: ==================================================
:: FULL SCAN
:: ==================================================

:fullScan
cls
echo.
echo ==================================================
echo                    FULL SCAN
echo ==================================================
echo.
echo WARNING:
echo.
echo A full scan can take a long time.
echo.
echo [1] Continue
echo [0] Cancel
echo.

set /p "confirm=Select an option: "

if "%confirm%"=="0" goto antivirus
if not "%confirm%"=="1" goto fullScan

cls
echo.
echo Starting full scan...
echo.

powershell -NoProfile -Command "Start-MpScan -ScanType FullScan"

echo.
echo Scan completed.
echo.
pause
goto antivirus



:: ==================================================
:: SCAN A FOLDER
:: ==================================================

:scanFolder
cls
echo.
echo ==================================================
echo                   SCAN A FOLDER
echo ==================================================
echo.

set "SCAN_PATH="
set /p "SCAN_PATH=Folder path: "

if not defined SCAN_PATH goto antivirus

if not exist "%SCAN_PATH%" (
    echo.
    echo The specified path does not exist.
    echo.
    pause
    goto antivirus
)

cls
echo.
echo Scanning:
echo.
echo %SCAN_PATH%
echo.

powershell -NoProfile -Command "Start-MpScan -ScanType CustomScan -ScanPath $env:SCAN_PATH"

echo.
echo Scan completed.
echo.
pause
goto antivirus



:: ==================================================
:: UPDATE MICROSOFT DEFENDER
:: ==================================================

:updateDefender
cls
echo.
echo ==================================================
echo                UPDATE ANTIVIRUS
echo ==================================================
echo.
echo Checking for updates...
echo.

powershell -NoProfile -Command "Update-MpSignature"

echo.
echo Update completed.
echo.
pause
goto antivirus



:: ==================================================
:: DETECTED THREATS
:: ==================================================

:threats
cls
echo.
echo ==================================================
echo                 DETECTED THREATS
echo ==================================================
echo.

powershell -NoProfile -Command "Get-MpThreatDetection | Select-Object ThreatID,InitialDetectionTime,Resources | Format-List"

echo.
echo ==================================================
echo.
echo  [1] Remove active threats
echo  [0] Back
echo.
echo ==================================================
echo.

set /p "option=Select an option: "

if "%option%"=="1" goto removeThreats
if "%option%"=="0" goto antivirus

goto threats



:: ==================================================
:: REMOVE THREATS
:: ==================================================

:removeThreats
cls
echo.
echo ==================================================
echo                  REMOVE THREATS
echo ==================================================
echo.
echo This option will attempt to remove active threats
echo detected by Microsoft Defender.
echo.
echo  [1] CONFIRM
echo  [0] CANCEL
echo.
echo ==================================================
echo.

set /p "confirm=Select an option: "

if "%confirm%"=="0" goto antivirus
if not "%confirm%"=="1" goto removeThreats

cls
echo.
echo ==================================================
echo                 REMOVING THREATS
echo ==================================================
echo.
echo Processing...
echo.

powershell -NoProfile -Command "Remove-MpThreat"

echo.
echo ==================================================
echo.
echo Operation completed.
echo.
pause
goto antivirus



:: ==================================================
:: EXIT
:: ==================================================

:exitTool
endlocal
exit