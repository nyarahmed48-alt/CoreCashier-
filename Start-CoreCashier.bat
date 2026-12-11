@echo off
rem ===========================================================================
rem  CoreCashier — open the till as a proper window on Windows
rem  CoreOS, Baghdad.  https://github.com/nyarahmed48-alt/CoreCashier-
rem ===========================================================================
rem
rem  Put this file in the SAME FOLDER as CoreCashier.html and double-click it.
rem  Edge (or Chrome) opens the till maximised with no address bar and no
rem  tabs, so it looks like a till and not like a web page.
rem
rem  Nothing is installed and nothing is copied. It runs from a USB stick.
rem
rem  One thing this deliberately does NOT do: give the browser its own
rem  profile.  A browser started with --user-data-dir keeps its own separate
rem  storage, so a shop that had been double-clicking the HTML would open
rem  this and find an empty till with none of its sales in it.  The books
rem  would still be there, in the other profile, but try telling that to a
rem  shopkeeper at eight in the morning.  Same browser, same profile, same
rem  books, however they open it.
rem ===========================================================================

setlocal EnableExtensions

rem --- so an Arabic folder name in the path survives
chcp 65001 >nul 2>&1

rem --- the folder this file is sitting in, with the trailing slash removed
set "HERE=%~dp0"
set "HERE=%HERE:~0,-1%"

rem --- which till to open.  A name can be passed in:
rem        Start-CoreCashier.bat CoreCashier_Demo.html
set "TILL=%~1"
if "%TILL%"=="" set "TILL=CoreCashier.html"

if not exist "%HERE%\%TILL%" goto :no_till

rem --- a file:// address: backslashes become forward slashes.
rem     An ordinary path C:\shop\till.html becomes file:///C:/shop/till.html,
rem     with three slashes.  A path on another machine on the shop's network,
rem     \\SHOP-PC\share\till.html, already starts with two slashes once they
rem     are turned round, and adding three more gives file://///SHOP-PC/...
rem     which opens nothing at all.  It takes two.
set "FULL=%HERE%\%TILL%"
set "URL=file:///%FULL:\=/%"
if "%FULL:~0,2%"=="\\" set "URL=file:%FULL:\=/%"

rem --- find a browser.  Edge is on every Windows 10 and 11.
set "BROWSER="
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "BROWSER=%LocalAppData%\Google\Chrome\Application\chrome.exe"

if not defined BROWSER goto :plain_open

rem --- --app is what removes the address bar and the tabs
start "" "%BROWSER%" --app="%URL%" --start-maximized
goto :eof

:plain_open
rem --- No Edge and no Chrome.  Open it in whatever the machine does use:
rem     the till works the same, it just has a browser's bars around it.
echo Edge and Chrome were not found. Opening in the default browser instead.
start "" "%HERE%\%TILL%"
goto :eof

:no_till
echo.
echo   Could not find %TILL% in this folder:
echo     %HERE%
echo.
echo   Put Start-CoreCashier.bat in the same folder as the till's .html file.
echo   To open a different one:  Start-CoreCashier.bat CoreCashier_Demo.html
echo.
pause
