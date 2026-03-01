@echo off
setlocal

echo.
echo ============================================
echo   GitHub Contribution Graph - Commit Script
echo ============================================
echo.

REM --- Git Repository Initialize ---
if not exist .git (
    echo [*] Initializing new git repository...
    git init
    git branch -M main
)

REM --- Initial file create ---
echo Project Start > data.txt
git add .
git commit --allow-empty -m "initial commit"

echo.
echo [*] Commits generate ho rahe hain...
echo.

REM =============================================
REM   FEBRUARY 2025 - FULL MONTH (1 to 28)
REM =============================================
echo --- February 2025 [Full Month] ---
for /L %%d in (1,1,9) do call :makecommit 2025-02-0%%d
for /L %%d in (10,1,28) do call :makecommit 2025-02-%%d

REM =============================================
REM   MARCH 2025 - FULL MONTH (1 to 31)
REM =============================================
echo --- March 2025 [Full Month] ---
for /L %%d in (1,1,9) do call :makecommit 2025-03-0%%d
for /L %%d in (10,1,31) do call :makecommit 2025-03-%%d

REM =============================================
REM   APRIL 2025 (2, 3, 4, 25)
REM =============================================
echo --- April 2025 ---
call :makecommit 2025-04-02
call :makecommit 2025-04-03
call :makecommit 2025-04-04
call :makecommit 2025-04-25

REM =============================================
REM   MAY 2025 (2nd, 8 to 26, 29th)
REM =============================================
echo --- May 2025 ---
call :makecommit 2025-05-02
for /L %%d in (8,1,9) do call :makecommit 2025-05-0%%d
for /L %%d in (10,1,26) do call :makecommit 2025-05-%%d
call :makecommit 2025-05-29

REM =============================================
REM   JUNE 2025 (1, 2, 10)
REM =============================================
echo --- June 2025 ---
call :makecommit 2025-06-01
call :makecommit 2025-06-02
call :makecommit 2025-06-10

REM =============================================
REM   JULY 2025 (1st)
REM =============================================
echo --- July 2025 ---
call :makecommit 2025-07-01

REM =============================================
REM   AUGUST 2025 (27th)
REM =============================================
echo --- August 2025 ---
call :makecommit 2025-08-27

REM =============================================
REM   FEBRUARY 2026 (26, 27, 28)
REM =============================================
echo --- February 2026 ---
call :makecommit 2026-02-26
call :makecommit 2026-02-27
call :makecommit 2026-02-28

REM =============================================
REM   MARCH 2026 (1 to 20)
REM =============================================
echo --- March 2026 ---
for /L %%d in (1,1,9) do call :makecommit 2026-03-0%%d
for /L %%d in (10,1,20) do call :makecommit 2026-03-%%d

echo.
echo ============================================
echo   DONE! Saare commits ban gaye!
echo ============================================
echo.
echo   Ab yeh karo:
echo   1. GitHub pe ek NEW repo banao (empty, no README)
echo   2. git remote add origin https://github.com/USERNAME/REPO.git
echo   3. git push -u origin main --force
echo.
echo ============================================
goto :done

REM =============================================
REM   SUBROUTINE - 2 commits per date
REM =============================================
:makecommit
set "CDATE=%~1"
echo   [+] %CDATE% - 2 commits creating...

REM --- Commit 1 : Morning 10:30 AM ---
set "GIT_AUTHOR_DATE=%CDATE%T10:30:00"
set "GIT_COMMITTER_DATE=%CDATE%T10:30:00"
echo %CDATE% - morning session >> data.txt
git add .
git commit -m "feat: work on %CDATE% morning" --date="%CDATE%T10:30:00" >nul 2>&1

REM --- Commit 2 : Evening 07:45 PM ---
set "GIT_AUTHOR_DATE=%CDATE%T19:45:00"
set "GIT_COMMITTER_DATE=%CDATE%T19:45:00"
echo %CDATE% - evening session >> data.txt
git add .
git commit -m "fix: update %CDATE% evening" --date="%CDATE%T19:45:00" >nul 2>&1

goto :eof

:done
set "GIT_AUTHOR_DATE="
set "GIT_COMMITTER_DATE="
endlocal
pause