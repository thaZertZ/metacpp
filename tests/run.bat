@echo off
setlocal enabledelayedexpansion enableextensions
chcp 65001 >nul 2>&1
pushd "%~dp0"

:Init
REM The C++ versions of the library to test
set "VERSIONS=c++11 c++14 c++17 c++20 c++23"
REM Count the versions
set /a NUM_VERSIONS=0
for %%V in (!VERSIONS!) do ( set /a NUM_VERSIONS+=1 )

REM Count the number of tests
set /a TOTAL=0
for /f "delims=" %%F in (' dir /b /a:-d ') do (
    if "%%~xF" == ".cpp" ( set /a TOTAL+=1 )
)
set /a RUNS=TOTAL*NUM_VERSIONS
set /a PASSED=0
set /a FAILED=0
set /a NOT_COMPILED=0

:Compile
mkdir "temp" >nul 2>&1 || goto :Oops
echo Starting compilation of !TOTAL! tests
for /f "delims=" %%F in (' dir /b /a:-d ') do ( if "%%~xF" == ".cpp" (
    REM Nice heading
    echo === "%%~nF" ===
    REm Do all versions at once
    for %%V in (!VERSIONS!) do (
        echo - for %%V:
        g++ -Wall -Wextra -Werror -pedantic -std=%%V "%%F" -o ".\temp\%%~nF-%%V"
        REM Check status
        if not !errorlevel! == 0 (
            set /a NOT_COMPILED+=1
            echo   - not compiled
        ) else (
            echo   - compiled
            REM Run and see
            call ".\temp\%%~nF-%%V"
            if not !errorlevel! == 0 (
                set /a FAILED+=1
                echo   - failed
            ) else (
                set /a PASSED+=1
                echo   - passed
            )
        )
    )
) )
rmdir /s /q ".\temp" >nul 2>&1

:Summary
echo Test summary across !TOTAL! tests for !NUM_VERSIONS! C++ versions:
echo !PASSED! passed
echo !FAILED! failed
echo !NOT_COMPILED! did not compile
REM Make some kind of test score

:Done
popd
endlocal
exit /b 0

:Oops
echo Oops
popd
endlocal
exit /b -1
