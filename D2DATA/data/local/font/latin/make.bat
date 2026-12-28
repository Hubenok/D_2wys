@echo off
rem
rem Root of Visual Developer Studio Common files.
set VSCommonDir=c:\PROGRA~1\MICROS~1\COMMON
set D2Drive=c:
set D2Folder=D2

rem
rem Root of Visual Developer Studio installed files.
rem
set MSDevDir=c:\PROGRA~1\MICROS~1\COMMON\msdev98

rem
rem Root of Visual C++ installed files.
rem
set MSVCDir=c:\PROGRA~1\MICROS~2\VC98

rem
rem VcOsDir is used to help create either a Windows 95 or Windows NT specific path.
rem
set VcOsDir=WIN98
if "%OS%" == "Windows_NT" set VcOsDir=WINNT

rem
echo Setting environment for using Microsoft Visual C++ tools.
rem

if "%OS%" == "Windows_NT" set PATH=%MSDevDir%\BIN;%MSVCDir%\BIN;%VSCommonDir%\TOOLS\%VcOsDir%;%VSCommonDir%\TOOLS;%PATH%
if "%OS%" == "" set PATH="%MSDevDir%\BIN";"%MSVCDir%\BIN";"%VSCommonDir%\TOOLS\%VcOsDir%";"%VSCommonDir%\TOOLS";"%windir%\SYSTEM";"%PATH%"
set INCLUDE=%MSVCDir%\ATL\INCLUDE;%MSVCDir%\INCLUDE;%MSVCDir%\MFC\INCLUDE;%INCLUDE%
set LIB=%MSVCDir%\LIB;%MSVCDir%\MFC\LIB;%LIB%

set VcOsDir=
set VSCommonDir=

set PATH=%D2Drive%\%D2Folder%\bin;%PATH%

set PATH=C:\PROGRA~1\MICROS~3\VC98\BIN\;%PATH%
set D2FONTDIR=%D2Drive%\%D2Folder%\data\local\font
set D2DOCSDIR=%D2Drive%\%D2Folder%\data\local\docs\deu
set D2BINDIR=%D2Drive%\%D2Folder%\bin
set BETA=1
set EXPANSION=0
set GUILD=0
set D2TEXTCALC=0
set D2SOUNDDIR=%D2Drive%\%D2Folder%\data\local\sfx
set D2FONTTYPE=latin
set SCROLLINGPIXELWIDTH=295


d2crop -e32 -C Font24.rsp -P \d2\data\global\palette\static\pal.dat -o Font24.dc6 -u -a256 -t 
d2font Font24.txt Font24.tbl

d2crop -e32 -C Font30.rsp -P \d2\data\global\palette\static\pal.dat -o Font30.dc6 -u -a256 -t 
d2font Font30.txt Font30.tbl

d2crop -e32 -C Font42.rsp -P \d2\data\global\palette\static\pal.dat -o Font42.dc6 -u -a256 -t 
d2font Font42.txt Font42.tbl

d2crop -e32 -C Fontexocet10.rsp -P \d2\data\global\palette\static\pal.dat -o Fontexocet10.dc6 -u -a256 -t 
d2font Fontexocet10.txt Fontexocet10.tbl
