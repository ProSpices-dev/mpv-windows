@echo off
setlocal enabledelayedexpansion

:: ========================================
:: CONFIG - Edit these paths if needed
:: ========================================
set FFMPEG=C:\Users\Ahmed\Desktop\MPC\ffmpeg.exe
set REALESRGAN=C:\Users\Ahmed\Desktop\Real-ESRGAN\realesrgan-ncnn-vulkan.exe
set MODEL=realesrgan-x4plus

:: ========================================
echo ========================================
echo        Video Frame Enhancer
echo ========================================
echo.

:: Input video
set /p VIDEO="Drag and drop video file here (or type path): "

:: Remove surrounding quotes if dragged
set VIDEO=%VIDEO:"=%

if not exist "%VIDEO%" (
    echo ERROR: Video file not found.
    pause
    exit /b
)

:: Output folder
for %%F in ("%VIDEO%") do set BASENAME=%%~nF
set OUTDIR=%~dp0enhanced_%BASENAME%
mkdir "%OUTDIR%\frames" 2>nul
mkdir "%OUTDIR%\enhanced" 2>nul

echo.
echo Choose extraction mode:
echo   1. Extract specific frame by NUMBER
echo   2. Extract frame at specific TIME (hh:mm:ss)
echo   3. Extract ALL frames in a time RANGE
echo.
set /p MODE="Enter choice (1/2/3): "

if "%MODE%"=="1" (
    set /p FRAMENUM="Enter frame number (e.g. 100): "
    echo Extracting frame !FRAMENUM!...
    "%FFMPEG%" -i "%VIDEO%" -vf "select=eq(n\,!FRAMENUM!)" -vsync 0 "%OUTDIR%\frames\frame_!FRAMENUM!.png" -y
)

if "%MODE%"=="2" (
    set /p TIMESTAMP="Enter timestamp (e.g. 00:01:23): "
    echo Extracting frame at !TIMESTAMP!...
    "%FFMPEG%" -ss !TIMESTAMP! -i "%VIDEO%" -frames:v 1 "%OUTDIR%\frames\frame_!TIMESTAMP::=-!.png" -y
)

if "%MODE%"=="3" (
    set /p STARTTIME="Enter start time (e.g. 00:01:00): "
    set /p ENDTIME="Enter end time (e.g. 00:01:05): "
    set /p FPS="Extract how many frames per second? (e.g. 1 or 2): "
    echo Extracting frames from !STARTTIME! to !ENDTIME!...
    "%FFMPEG%" -ss !STARTTIME! -to !ENDTIME! -i "%VIDEO%" -vf "fps=!FPS!" "%OUTDIR%\frames\frame_%%04d.png" -y
)

echo.
echo Frames extracted to: %OUTDIR%\frames
echo.
echo Enhancing with Real-ESRGAN (model: %MODEL%)...
echo This may take a moment per frame...
echo.

for %%F in ("%OUTDIR%\frames\*.png") do (
    echo Enhancing: %%~nxF
    "%REALESRGAN%" -i "%%F" -o "%OUTDIR%\enhanced\%%~nF_enhanced.png" -n %MODEL%
)

echo.
echo ========================================
echo Done! Enhanced frames saved to:
echo %OUTDIR%\enhanced\
echo ========================================
pause
