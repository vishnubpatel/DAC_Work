@echo off
if exist "%SystemRoot%\system32\SOServer.exe" goto START
if not exist "C:\Windows\SysWOW64\SOServer.exe" goto NO_SOServer

:START
start ..\bin\camonitor TEST:ai TEST:ao TEST:string
..\bin\opcIocShell.exe ./st.cmd

goto END

:NO_SOServer
@echo ----------------------------------------------------------------------------------------------
@echo PROBLEM: SOFTING OPC SIMULATOR HAS NOT BEEN INSTALLED OR HAS NOT BEEN SUCESSFULLY REGISTERED!
@echo RUN SETUP WITH ADMINISTRATOR PRIVILIGES AGAIN, PLEASE
@echo AFTER INSTALLATION START ME AGAIN AND ENJOY.
@echo ----------------------------------------------------------------------------------------------

:END

cd ..
pause
@echo on
