@echo off
setlocal enabledelayedexpansion enableextensions
chcp 65001 >nul 2>&1
pushd "%~dp0\src" >nul 2>&1

:Init
REM Output file
set "OUTPUT=..\metacpp.hpp"
copy /y nul "!OUTPUT!" >nul 2>&1

REM Compilation order separating files by spaces
set "ORDER=config.hpp base.hpp qualifiers.hpp traits.hpp concepts.hpp lists.hpp math.hpp undef.hpp"

REM Temporary file for gathered includes
set "INCLUDES=%temp%\metacpp-includes.tmp"
copy /y nul "!INCLUDES!" >nul 2>&1

REM File with the regex search strings for valid lines
set "STRINGS=%temp%\metacpp-search-strings.tmp"
copy /y nul "!STRINGS!" >nul 2>&1

REM The filename of the file after which the includes should be put
REM If this variable is empty, the includes are put at the top of the file
set "INSERT_AFTER="

:Checks
REM Flag variable
set /a FAILED=0
REM Check if we specified a file which is not in the compliation list
if not "!INSERT_AFTER!" == "" if "!ORDER:%INSERT_AFTER%=!" == "!ORDER!" (
    set /a FAILED=1
    call :NoInsertFile "!INSERT_AFTER!"
)
REM Check if the files in the compilation list all exist
for %%F in (!ORDER!) do (
    if not exist ".\%%~F" (
        set /a FAILED=1
        REM This shows multiple ones
        call :NoFile "%%~F"
    )
)
if not !FAILED! == 0 ( goto :Exit )

:Includes
(

    REM Gather all includes into one file
    for %%F in (!ORDER!) do (
        findstr /r /c:"^#include <..*>" "%%~fF"
    )

) > "!INCLUDES!"

:Strings
REM Create a file with the regex searcg strings by using all file names to
REM generate a series of the same three lines to remove, plus the includes
(
    echo ^^#include ..*
    for %%F in (!ORDER!) do (
        set "NAME=%%~nF_HPP"
        REM call :ToAllCaps "NAME"
        echo ^^^^#ifndef METACPP_!NAME! *$
        echo ^^^^#define METACPP_!NAME! *$
        echo ^^^^#endif // METACPP_!NAME! *$
    )
) > "!STRINGS!"

:Compile
REM It would be useful if we sorted all `#include`s, deduplicated them, put them at the top
REM after a custom marker in a comment that then gets removed
(

    echo #ifndef METACPP_HPP
    echo #define METACPP_HPP
    echo.
    REM If this is empty we paste the includes at the top
    if "!INSERT_AFTER!" == "" (
        echo.
        echo // ======== Pasted includes ========
        type "!INCLUDES!"
        echo.
    )
    for %%F in (!ORDER!) do (
        echo // ======== %%F ========
        REM Exclude all things we don't want by filtering out (`/v`) lines that contain any of the search
        REM strings we specified. We use `/i` to be case insensitive when matching strings for the
        REM include guards
        findstr /i /v /r /g:"!STRINGS!" "%%~fF"
        echo.
        REM Paste includes after the file
        if "%%~F" == "!INSERT_AFTER!" (
            echo // ======== Pasted includes ========
            type "!INCLUDES!"
            echo.
        )
        echo.
    )
    echo #endif // METACPP_HPP

) >> "!OUTPUT!"

:Done
del /f /s /q "!INCLUDES!" >nul 2>&1
del /f /s /q "!STRINGS!" >nul 2>&1
popd >nul 2>&1
endlocal
exit /b 0

REM Called
:NoFile
echo File "%~1", included in the header compilation list, could not be found.
exit /b 0

REM Called
:NoInsertFile
echo No file is present in the header compilation list that matches
echo the file "%~1" after which to insert includes.
exit /b 0

:Exit
del /f /s /q "!INCLUDES!" >nul 2>&1
del /f /s /q "!STRINGS!" >nul 2>&1
popd >nul 2>&1
endlocal
exit /b -1
