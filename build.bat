@echo off
setlocal EnableExtensions DisableDelayedExpansion

pushd "%~dp0" >nul 2>&1
if errorlevel 1 (
    echo [ERREUR] Impossible d'acceder au dossier du projet.
    exit /b 1
)

echo ========================================================
echo   EXE.exe - Compilation Windows
echo ========================================================

call :resolve_compiler
if errorlevel 1 goto :failure

if not exist "src\Program.cs" (
    echo [ERREUR] src\Program.cs est introuvable.
    goto :failure
)
if not exist "src\*.cs" (
    echo [ERREUR] Aucune source C# trouvee dans src.
    goto :failure
)

set "MANIFEST_OPT="
if exist "src\app.manifest" set "MANIFEST_OPT=/win32manifest:src\app.manifest"

set "ICON_OPT="
if exist "assets\icon.ico" set "ICON_OPT=/win32icon:assets\icon.ico"
if exist "src\icon.ico" set "ICON_OPT=/win32icon:src\icon.ico"
if exist "icon.ico" set "ICON_OPT=/win32icon:icon.ico"

:: Le fichier temporaire reste dans le projet pour garantir un remplacement sur le meme volume.
set "BUILD_OUTPUT=EXE.build.%RANDOM%.%RANDOM%.tmp.exe"
if exist "%BUILD_OUTPUT%" (
    echo [ERREUR] Le fichier temporaire existe deja : "%BUILD_OUTPUT%".
    echo [INFO] Relancez le script pour generer un autre nom temporaire.
    goto :failure
)

echo [INFO] Compilateur : "%CSC%"
echo [INFO] Sources : src\*.cs
echo [INFO] Compilation en cours...
set "BUILD_STARTED=1"
"%CSC%" /nologo /utf8output /target:winexe /optimize+ /platform:anycpu ^
    /out:"%BUILD_OUTPUT%" ^
    %MANIFEST_OPT% ^
    %ICON_OPT% ^
    /reference:System.dll ^
    /reference:System.Core.dll ^
    /reference:System.Drawing.dll ^
    /reference:System.Windows.Forms.dll ^
    src\*.cs
if errorlevel 1 goto :failure

if not exist "%BUILD_OUTPUT%" (
    echo [ERREUR] Le compilateur n'a pas produit le fichier attendu.
    goto :failure
)

move /y "%BUILD_OUTPUT%" "EXE.exe" >nul
if errorlevel 1 (
    echo [ERREUR] Impossible de remplacer EXE.exe. Fermez l'application si elle est en cours d'execution.
    goto :failure
)

echo [OK] Compilation terminee : "%CD%\EXE.exe"
popd >nul
if not defined GITHUB_ACTIONS if not defined CI pause
exit /b 0

:resolve_compiler
if not defined CSC goto :find_default_compiler
set "CSC_OVERRIDE=%CSC%"
if exist "%CSC_OVERRIDE%" goto :use_override_path
set "CSC="
for /f "delims=" %%C in ('where "%CSC_OVERRIDE%" 2^>nul') do if not defined CSC set "CSC=%%C"
if defined CSC goto :compiler_found
echo [ERREUR] Le compilateur defini dans CSC est introuvable : "%CSC_OVERRIDE%".
exit /b 1

:use_override_path
set "CSC=%CSC_OVERRIDE%"
goto :compiler_found

:find_default_compiler
set "CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if exist "%CSC%" goto :compiler_found
set "CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
if exist "%CSC%" goto :compiler_found

set "CSC="
for /f "delims=" %%C in ('where csc.exe 2^>nul') do if not defined CSC set "CSC=%%C"
if not defined CSC (
    echo [ERREUR] csc.exe est introuvable.
    echo [INFO] Installez le compilateur .NET Framework 4.x ou definissez CSC vers csc.exe.
    exit /b 1
)

:compiler_found
exit /b 0

:failure
if defined BUILD_STARTED echo [ERREUR] Echec de la compilation. Le binaire precedent, s'il existait, a ete conserve.
if defined BUILD_STARTED if exist "%BUILD_OUTPUT%" del /f /q "%BUILD_OUTPUT%" >nul 2>&1
if defined BUILD_STARTED if exist "%BUILD_OUTPUT%" echo [AVERTISSEMENT] Fichier temporaire non supprime : "%BUILD_OUTPUT%".
popd >nul
if not defined GITHUB_ACTIONS if not defined CI pause
exit /b 1
