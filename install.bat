@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title PUKEY 女神 · Fam 角色替换 MOD v0.1
echo ==============================================
echo    PUKEY 女神 - Fam 角色替换 MOD  v0.1
echo    前提：游戏内已装好 UE4SS + MovieSwap
echo ==============================================
echo.
if "%~1"=="" (set /p GAME=请粘贴游戏根目录（例：D:\Steam\steamapps\common\PUKEY_GODDESS_SHOT_TRICK）：) else (set GAME=%~1)
if "!GAME!"=="" goto cancel
set GAME=%GAME:"=%
:trimtail
if "!GAME:~-1!"==" " set GAME=!GAME:~0,-1!& goto trimtail
set DEST=!GAME!\PUKEY_GODDESS_SHOT_TRICK\Binaries\Win64\ue4ss\Mods\MovieSwap
if not exist "!DEST!" (
  echo.
  echo [错误] 找不到目录：
  echo     !DEST!
  echo  请确认路径正确，且游戏内已装好 UE4SS 和 MovieSwap。
  pause
  goto end
)
echo.
echo 目标：!DEST!
echo 正在复制 34 个视频文件 ...
xcopy "%~dp0Mods\MovieSwap\Movies" "!DEST!\Movies" /E /I /Y /Q >nul
if errorlevel 1 (
  echo [错误] 复制失败。请关闭游戏、确认有写入权限后重试。
  pause
  goto end
)
echo.
echo 完成。最后确认 ue4ss\Mods\mods.txt 中是：
echo     MovieSwap : 1
echo     FamSwap   : 0        ^(FamSwap 必须是 0^)
echo.
echo 进游戏坐到牌桌即可看到；游戏已开着的话按 F11 重新扫描。
pause
goto end
:cancel
echo 已取消。
pause
:end
endlocal
