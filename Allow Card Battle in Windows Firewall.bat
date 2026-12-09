@echo off
rem Lets Card Battle accept LAN games (TCP 7777 for the battle, UDP 7778 for auto-discovery).
rem Right-click this file and choose "Run as administrator". Only needed on the PC that HOSTS
rem (and on the joining PC if games are not found automatically).
net session >nul 2>&1
if %errorLevel% neq 0 (
  echo Please right-click this file and choose "Run as administrator".
  pause
  exit /b 1
)
rem Remove old rules first, including the BLOCK rules Windows creates when only one box was ticked
rem in its firewall prompt (a block rule always wins over an allow rule).
netsh advfirewall firewall delete rule name=all program="%~dp0CardBattle.exe" >nul 2>&1
netsh advfirewall firewall delete rule name="Card Battle" >nul 2>&1
netsh advfirewall firewall add rule name="Card Battle" dir=in action=allow program="%~dp0CardBattle.exe" enable=yes profile=any
netsh advfirewall firewall add rule name="Card Battle" dir=in action=allow protocol=TCP localport=7777 profile=any
netsh advfirewall firewall add rule name="Card Battle" dir=in action=allow protocol=UDP localport=7778 profile=any
echo.
echo Done. Card Battle can now host and find games on your network
echo (Private and Public Wi-Fi profiles).
pause
