@echo off
rem
rem Root of Visual Developer Studio Common files.
set VSCommonDir=c:\PROGRA~1\MICROS~2\COMMON
set D2Drive=c:
set D2Folder=d2

rem
rem Root of Visual Developer Studio installed files.
rem
set MSDevDir=c:\PROGRA~1\MICROS~2\COMMON\msdev98

rem
rem Root of Visual C++ installed files.
rem
set MSVCDir=c:\PROGRA~1\MICROS~2\VC98

rem
rem VcOsDir is used to help create either a Windows 95 or Windows NT specific path.
rem
set VcOsDir=WIN95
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


set PATH=C:\PROGRA~1\MICROS~2\VC98\BIN\;%PATH%
set D2FONTDIR=%D2Drive%\%D2Folder%\data\local\font
set D2DOCSDIR=%D2Drive%\%D2Folder%\data\local\docs\pol
set D2BINDIR=%D2Drive%\%D2Folder%\bin
set BETA=1
set EXPANSION=0
set GUILD=0
set D2TEXTCALC=0
set D2SOUNDDIR=%D2Drive%\%D2Folder%\data\local\sfx
set D2FONTTYPE=latin2
set SCROLLINGPIXELWIDTH=295


del act1.txt
del act2.txt
del act3.txt
del act4.txt

del beta\act1.txt
del beta\act2.txt
del beta\act3.txt
del beta\act4.txt


nmake
