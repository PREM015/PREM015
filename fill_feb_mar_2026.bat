@echo off
setlocal

echo.
echo ================================================
echo   26 Feb 2026 - 20 March 2026 Commit Script
echo ================================================
echo.

REM --- Agar repo nahi hai toh init karo ---
if not exist .git (
    echo [*] Git repo init ho raha hai...
    git init
    git branch -M main
)

REM --- File create ---
if not exist data.txt (
    echo Project initialized > data.txt
    git add .
    git commit --allow-empty -m "initial commit"
)

echo.
echo [*] Commits generate ho rahe hain...
echo.

REM =============================================
REM   FEBRUARY 2026 : 26, 27, 28
REM =============================================
echo --- February 2026 ---
call :makecommit 2026-02-26
call :makecommit 2026-02-27
call :makecommit 2026-02-28

REM =============================================
REM   MARCH 2026 : 1 to 20
REM =============================================
echo --- March 2026 ---
call :makecommit 2026-03-01
call :makecommit 2026-03-02
call :makecommit 2026-03-03
call :makecommit 2026-03-04
call :makecommit 2026-03-05
call :makecommit 2026-03-06
call :makecommit 2026-03-07
call :makecommit 2026-03-08
call :makecommit 2026-03-09
call :makecommit 2026-03-10
call :makecommit 2026-03-11
call :makecommit 2026-03-12
call :makecommit 2026-03-13
call :makecommit 2026-03-14
call :makecommit 2026-03-15
call :makecommit 2026-03-16
call :makecommit 2026-03-17
call :makecommit 2026-03-18
call :makecommit 2026-03-19
call :makecommit 2026-03-20

echo.
echo ================================================
echo   DONE! 26 Feb - 20 Mar 2026 commits ban gaye!
echo   Total: 23 days x 2 = 46 commits
echo ================================================
echo.
echo   Ab push karo:
echo   git push origin main --force
echo.
echo ================================================
goto :done

REM =============================================
REM   2 COMMITS PER DAY (Morning + Evening)
REM =============================================
:makecommit
set "CDATE=%~1"
echo   [+] %CDATE% - 2 commits...

REM --- Commit 1 : Morning 10:30 AM ---
set "GIT_AUTHOR_DATE=%CDATE%T10:30:00"
set "GIT_COMMITTER_DATE=%CDATE%T10:30:00"
echo %CDATE% - morning work >> data.txt
git add .
git commit -m "feat: work on %CDATE% morning" --date="%CDATE%T10:30:00" >nul 2>&1

REM --- Commit 2 : Evening 07:45 PM ---
set "GIT_AUTHOR_DATE=%CDATE%T19:45:00"
set "GIT_COMMITTER_DATE=%CDATE%T19:45:00"
echo %CDATE% - evening work >> data.txt
git add .
git commit -m "fix: update %CDATE% evening" --date="%CDATE%T19:45:00" >nul 2>&1

goto :eof

:done
set "GIT_AUTHOR_DATE="
set "GIT_COMMITTER_DATE="
endlocal
pause