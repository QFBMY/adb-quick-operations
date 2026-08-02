@echo off
echo 即将执行: adb tcpip 5555
echo 检查无误后按任意键执行...
pause > nul
adb tcpip 5555
pause