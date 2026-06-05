@echo off
SETLOCAL EnableExtensions

set EXE=caMCSClient.exe

FOR /F %%x IN ('tasklist /NH /FI "IMAGENAME eq %EXE%"') DO IF %%x == %EXE% goto ProcessFound

goto ProcessNotFound

:ProcessFound

echo Cryo-MCS Client is running......
pause
goto END
:ProcessNotFound
start %EXE%
goto END
:END
echo Finished!
