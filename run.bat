@echo off
setlocal enabledelayedexpansion

echo [1/3] Searching for JDK (Compiler)...

set "PATHS_TO_CHECK="C:\Program Files\Java" "C:\Program Files\Eclipse Adoptium" "%USERPROFILE%\.jdks""

for %%D in (%PATHS_TO_CHECK%) do (
    if exist "%%~D" (
        for /f "delims=" %%F in ('dir /b /ad "%%~D\jdk*" 2^>nul') do (
            if exist "%%~D\%%F\bin\javac.exe" (
                set "JAVA_HOME=%%~D\%%F"
                goto :found_jdk
            )
        )
        for /f "delims=" %%F in ('dir /b /ad "%%~D\openjdk*" 2^>nul') do (
            if exist "%%~D\%%F\bin\javac.exe" (
                set "JAVA_HOME=%%~D\%%F"
                goto :found_jdk
            )
        )
    )
)

if defined JAVA_HOME (
    if exist "%JAVA_HOME%\bin\javac.exe" (
        goto :found_jdk
    )
)

echo.
echo [ERROR] No JDK found in Program Files or %USERPROFILE%\.jdks
echo Please make sure JDK is installed.
echo.
pause
exit /b

:found_jdk
set "PATH=%JAVA_HOME%\bin;%PATH%"
echo [2/3] Using JDK: %JAVA_HOME%
echo.

echo [3/3] Launching Maven and building project...
call .\mvnw clean package -DskipTests
echo [SUCCESS] Starting application...
java -jar target/Demo-0.0.1-SNAPSHOT.jar
pause

