@echo off
setlocal

echo.
echo ================================================
echo   20 Feb 2026 - 25 Feb 2026 Commit Script
echo ================================================
echo.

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
REM   FEBRUARY 2026 : 20, 21, 22, 23, 24, 25
REM =============================================
echo --- February 2026 (20-25) ---
call :makecommit 2026-02-20
call :makecommit 2026-02-21
call :makecommit 2026-02-22
call :makecommit 2026-02-23
call :makecommit 2026-02-24
call :makecommit 2026-02-25

echo.
echo ================================================
echo   DONE! 20-25 Feb 2026 commits ban gaye!
echo   Total: 6 days x 2 = 12 commits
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