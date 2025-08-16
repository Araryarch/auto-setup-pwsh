@echo off
setlocal enabledelayedexpansion

echo ===============================
echo   Setup Dev Environment
echo ===============================

:: --- Function untuk install dengan cek ---
:check_install
    set "PKG=%~1"
    set "ID=%~2"
    echo.
    echo [*] Cek %PKG% ...
    winget list --id %ID% >nul 2>&1
    if errorlevel 1 (
        echo [!] %PKG% belum ada, install...
        winget install --id %ID% -e --silent
    ) else (
        echo [✓] %PKG% sudah ada, skip.
    )
    goto :eof

:: --- Install packages ---
call :check_install "zoxide" "ajeetdsouza.zoxide"
call :check_install "oh-my-posh" "JanDeDobbeleer.OhMyPosh"
call :check_install "Git" "Git.Git"
call :check_install "Node.js LTS" "OpenJS.NodeJS.LTS"
call :check_install "Bun" "Oven-sh.Bun"
call :check_install "MSYS2" "MSYS2.MSYS2"

:: --- Install pnpm lewat npm ---
echo.
echo [*] Cek pnpm ...
pnpm -v >nul 2>&1
if errorlevel 1 (
    echo [!] pnpm belum ada, install via npm...
    call npm install -g pnpm
) else (
    echo [✓] pnpm sudah ada, skip.
)

:: --- Setup PowerShell Profile ---
echo.
echo ===============================
echo   Setup PowerShell Profile
echo ===============================

for /f "delims=" %%i in ('powershell -NoProfile -Command "$PROFILE"') do set PROFILE=%%i

:: Pastikan folder ada
powershell -NoProfile -Command "New-Item -ItemType Directory -Force -Path (Split-Path -Parent $PROFILE)" >nul 2>&1

:: Isi file profile
(
echo function c {^
    clear^
}
echo.
echo Invoke-Expression (^& { (zoxide init powershell ^| Out-String) })
echo.
echo oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\catppuccin_mocha.omp.json" ^| Invoke-Expression
echo.
echo function zadd {^
    zoxide add .^
}
echo.
echo function c_cpp {^
    param ([string]$sourceFile)^
    $outputFile = $sourceFile -replace '\.cpp$', ''^
    g++ $sourceFile -o $outputFile^
    if ($?) { Start-Process -FilePath ".\$outputFile" -NoNewWindow -Wait }^
}
echo.
echo function c_c {^
    param ([string]$sourceFile)^
    $outputFile = $sourceFile -replace '\.c$', ''^
    g++ $sourceFile -o $outputFile^
    if ($?) { Start-Process -FilePath ".\$outputFile" -NoNewWindow -Wait }^
}
echo.
echo function nrt { npm run test }
echo function nrb { npm run build }
echo function nrd { npm run dev }
echo.
echo function prt { pnpm run test }
echo function prb { pnpm run build }
echo function prd { pnpm run dev }
echo.
echo function brt { bun run test }
echo function brb { bun run build }
echo function brd { bun run dev }
) > "%PROFILE%"

:: Reload profile
powershell -NoProfile -Command ". $PROFILE"

echo.
echo ===============================
echo   DONE! Restart PowerShell biar aktif
echo ===============================
pause
endlocal
