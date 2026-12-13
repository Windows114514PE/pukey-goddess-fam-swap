@echo off
setlocal enabledelayedexpansion
title PUKEY 女神 · Fam 角色替换 MOD  v0.1
echo ==============================================
echo   PUKEY 女神 · Fam 角色替换 MOD  v0.1
echo   需要游戏内已装好 UE4SS + MovieSwap
echo ==============================================
echo.
set /p GAME=请粘贴游戏根目录（例如 D:\Steam\steamapps\common\PUKEY_GODDESS_SHOT_TRICK）: 
if "%GAME%"=="" goto cancel
set GAME=%GAME:"=%
set DEST=%GAME%\PUKEY_GODDESS_SHOT_TRICK\Binaries\Win64\ue4ss\Mods\MovieSwap
if not exist "!DEST!" (
  echo.
  echo [错误] 没找到这个目录：
  echo   !DEST!
  echo.
  echo 请确认：1^) 路径填写正确；2^) 游戏内已装好 UE4SS 和 MovieSwap。
  pause
  goto end
)
echo.
echo 目标目录: !DEST!
echo 正在复制 34 个视频文件 ...
xcopy "%~dp0Mods\MovieSwap\Movies" "!DEST!\Movies" /E /I /Y /Q >nul
if errorlevel 1 (
  echo [错误] 复制失败，请检查游戏是否正在运行、是否有写入权限。
  pause
  goto end
)
echo.
echo 完成！最后确认一下 ue4ss\Mods\mods.txt 里是：
echo    MovieSwap : 1
echo    FamSwap   : 0        ^(FamSwap 必须是 0^)
echo.
echo 进游戏坐到牌桌即可看到；游戏已开着的话按 F11 重新扫描。
pause
goto end
:cancel
echo 已取消。
pause
:end
endlocal
