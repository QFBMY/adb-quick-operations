@echo off
title 一键添加 platform-tools 到环境变量
setlocal enabledelayedexpansion

:: 获取脚本所在目录（即 platform-tools 的完整路径）
set "FOLDER_PATH=%~dp0"
set "FOLDER_PATH=!FOLDER_PATH:~0,-1!"

echo 检测到文件夹路径: !FOLDER_PATH!
echo ========================================

:: ---------- 1. 添加用户变量 (User PATH) ----------
echo [1] 正在配置 用户变量 ...
for /f "tokens=2*" %%a in ('reg query HKCU\Environment /v PATH 2^>nul') do set "USER_PATH=%%b"
if not defined USER_PATH set "USER_PATH="

echo !USER_PATH! | findstr /i "!FOLDER_PATH!" >nul
if errorlevel 1 (
    setx PATH "!FOLDER_PATH!;!USER_PATH!" >nul
    echo 用户变量 添加成功。
) else (
    echo 用户变量 已存在该路径，跳过。
)

:: ---------- 2. 添加系统变量 (System PATH, 需管理员) ----------
echo.
echo [2] 正在配置 系统变量 ...

:: 检查是否以管理员权限运行
net session >nul 2>&1
if errorlevel 1 (
    echo 当前非管理员权限！跳过系统变量配置。
    echo 如需添加系统变量，请右键此文件选择 "以管理员身份运行"。
) else (
    for /f "tokens=2*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v PATH 2^>nul') do set "SYS_PATH=%%b"
    if not defined SYS_PATH set "SYS_PATH="
    
    echo !SYS_PATH! | findstr /i "!FOLDER_PATH!" >nul
    if errorlevel 1 (
        setx /M PATH "!FOLDER_PATH!;!SYS_PATH!" >nul
        echo 系统变量 添加成功。
    ) else (
        echo 系统变量 已存在该路径，跳过。
    )
)

echo.
echo ========================================
echo 操作完成！请重启 CMD 窗口使变量生效。
pause