@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title PUKEY 女神 · Fam 角色替换 MOD —— 卸载
echo ==============================================
echo    PUKEY 女神 - Fam 角色替换 MOD  卸载
echo ==============================================
echo.
if "%~1"=="" (set /p GAME=请粘贴游戏根目录（例：D:\Steam\steamapps\common\PUKEY_GODDESS_SHOT_TRICK）：) else (set GAME=%~1)
if "!GAME!"=="" goto cancel
set GAME=%GAME:"=%
:trimtail
if "!GAME:~-1!"==" " set GAME=!GAME:~0,-1!& goto trimtail
set DEST=!GAME!\PUKEY_GODDESS_SHOT_TRICK\Binaries\Win64\ue4ss\Mods\MovieSwap
if not exist "!DEST!\Movies" (
  echo.
  echo [错误] 找不到目录：
  echo     !DEST!\Movies
  echo  请确认路径正确（这里需要已经装过 MovieSwap）。
  pause
  goto end
)
set /a HAVE=0
for /f "usebackq delims=" %%p in ("%~dp0uninstall-manifest.txt") do (
  if exist "!DEST!\Movies\%%p" set /a HAVE+=1
)
if !HAVE!==0 (
  echo.
  echo 没有发现本 MOD 的文件，可能已经卸载过了。
  pause
  goto end
)
echo.
echo 找到 !HAVE! 个属于本 MOD 的文件，位于：
echo     !DEST!\Movies\Bacchus\Movie\Fam
echo 只会删除这些文件并清理空目录，不动 mods.txt，也不动 UE4SS 本身，
echo 其它来源的 Fam 视频不会被碰。
echo.
if /i "%~2"=="--yes" goto dodelete
set /p OK=确认卸载？(Y/N)：
if /i not "!OK:~0,1!"=="Y" goto cancel
:dodelete
echo.
set /a GONE=0
for /f "usebackq delims=" %%p in ("%~dp0uninstall-manifest.txt") do (
  if exist "!DEST!\Movies\%%p" (
    del /q "!DEST!\Movies\%%p"
    if not exist "!DEST!\Movies\%%p" set /a GONE+=1
  )
)
set "FAM=!DEST!\Movies\Bacchus\Movie\Fam"
for /d %%d in ("!FAM!\STANDBY_A_TYPEA_20261014\*") do rd "%%d" 2>nul
rd "!FAM!\STANDBY_A_TYPEA_20261014" 2>nul
echo 已删除 !GONE! 个文件。
if !GONE! LSS !HAVE! (
  echo [提示] 有文件没能删除。请先完全退出游戏再试一次。
  pause
)
echo.
echo 进游戏按 F11 重新扫描（或重启游戏），Fam 就会回到原版动画。
echo mods.txt 里的 MovieSwap / FamSwap 设置保持不变即可。
pause
goto end
:cancel
echo 已取消，未做任何修改。
pause
:end
endlocal
