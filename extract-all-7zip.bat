@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul

REM ============================================
REM  Archive Extractor for RAR/ZIP/7Z (uses 7-Zip)
REM  Extracts full contents of each archive
REM  into its own subfolder under extracted/
REM ============================================

set "SEVENZIP=C:\Program Files\7-Zip\7z.exe"

if not exist "%SEVENZIP%" (
    echo HATA: 7-Zip bulunamadi: "%SEVENZIP%"
    echo Lutfen bu satiri kendi 7-Zip kurulum yoluna gore duzenle:
    echo   set "SEVENZIP=C:\Program Files\7-Zip\7z.exe"
    pause
    exit /b 1
)

set "BASE=%~dp0extracted"
mkdir "%BASE%" 2>nul

set /a count=0
set /a ok=0
set /a fail=0

for %%f in (*.rar *.zip *.7z) do (
    set /a count+=1
    echo [!count!] Isleniyor: %%f
    mkdir "%BASE%\%%~nf" 2>nul
    "%SEVENZIP%" x "%%f" -o"%BASE%\%%~nf" -y >nul 2>output.log
    if !errorlevel! equ 0 (
        set /a ok+=1
    ) else (
        set /a fail+=1
        echo     -^> HATA olustu, output.log dosyasina bak
    )
)
del /q output.log 2>nul

echo.
echo ================================
echo Toplam %count% arsiv tarandi.
echo Basarili: %ok%   Basarisiz: %fail%
echo Sonuclar: %BASE%
echo ================================
echo.

set /p onay=Arsiv dosyalarini (rar/zip/7z) silmek istiyor musun? (E/H): 
if /i "%onay%"=="E" (
    del /q *.rar *.zip *.7z 2>nul
    echo Arsiv dosyalari silindi.
) else (
    echo Arsiv dosyalari silinmedi.
)

pause
