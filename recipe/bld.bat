@echo on
setlocal EnableDelayedExpansion

:: The wxpython build system searches for wxwidgets library files
:: and the wx/setup.h file in build/wxbld/lib/vc_<arch>_dll/, where
:: <arch> is either 'x64' or 'arm64' (we only build x64 at present).
::
:: See in buid_wxpy.py:
::
::  - getMSWSettings()
::  - getBuildDir()

mkdir build\wxbld\lib\vc_x64_dll\

xcopy /y /e /s %PREFIX%\Library\lib\vc_x64_dll build\wxbld\lib\vc_x64_dll\
if errorlevel 1 exit 1

set "DOXYGEN=%BUILD_PREFIX%\Library\bin\doxygen.exe"

"%PYTHON%" build_wxpy.py dox etg sip         --no_magic --use_syswx --prefix="%PREFIX%" --jobs="%CPU_COUNT%" --extra_make="-v" --verbose

if errorlevel 1 exit 1

"%PYTHON%" build_wxpy.py build_py install_py --no_magic --use_syswx --prefix="%PREFIX%" --jobs="%CPU_COUNT%" --extra_make="-v" --verbose

if errorlevel 1 exit 1
