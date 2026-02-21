@echo off
title Baseserveur - Panneau de controle
color 09

:menu
cls
echo.
echo  ===========================================
echo       BASESERVEUR - Panneau de controle M2TS
echo  ===========================================
echo.
echo        [1] Lancer le serveur
echo.
echo        [2] Supprimer le cache
echo.
echo        [3] Quitter
echo.
echo  ===========================================
echo.
set /p answer="  Choisissez une option > "
if "%answer%"=="1" goto :start_server
if "%answer%"=="2" goto :clear_cache
if "%answer%"=="3" goto :quit
echo.
echo  Option invalide, réessayez...
ping localhost -n 2 >nul
goto :menu

:start_server
cls
color 0a
echo.
echo  Lancement du serveur en cours...
echo.
ping localhost -n 2 >nul
cd /d "C:\baseserveur"
"C:\baseserveur\server\FXServer.exe" +exec server.cfg
pause
goto :menu

:clear_cache
cls
color 0e
echo.
echo  Suppression du cache en cours...
echo.
if exist "C:\baseserveur\cache" (
    rmdir /s /q "C:\baseserveur\cache"
    echo  Cache supprime avec succes !
) else (
    echo  Aucun dossier cache trouve.
)
echo.
ping localhost -n 2 >nul
echo  Appuyez sur une touche pour revenir au menu...
pause >nul
color 09
goto :menu

:quit
cls
echo.
echo  Fermeture en cours...
ping localhost -n 2 >nul
exit