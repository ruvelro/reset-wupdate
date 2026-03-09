@echo off
REM ==========================================
REM SCRIPT PARA REINICIAR WINDOWS UPDATE
REM ==========================================
REM Este script detiene servicios, renombra carpetas y reinicia el sistema
REM Requiere permisos de administrador

cls
echo.
echo ==========================================
echo REINICIO COMPLETO DE WINDOWS UPDATE
echo ==========================================
echo.
pause

REM ==========================================
REM PASO 1: DETENER SERVICIOS
REM ==========================================
echo.
echo [1/4] Deteniendo servicios de Windows Update...
echo.
net stop wuauserv
echo Servicio Windows Update detenido
pause

net stop cryptsvc
echo Servicio de Criptografía detenido
pause

net stop bits
echo Servicio BITS detenido
pause

sc stop msiserver
echo Servicio Instalador de Windows detenido
pause

REM ==========================================
REM PASO 2: DETENER COLA DE IMPRESIÓN (opcional pero recomendado)
REM ==========================================
echo.
echo [2/4] Deteniendo servicio de Cola de Impresión...
echo.
net stop spooler
echo Cola de Impresión detenida
pause

REM ==========================================
REM PASO 3: RENOMBRAR CARPETAS DE CACHÉ
REM ==========================================
echo.
echo [3/4] Renombrando carpetas de actualización...
echo.

REM Renombrar SoftwareDistribution
cd %systemroot%
if exist SoftwareDistribution (
    ren SoftwareDistribution SoftwareDistribution.old
    if errorlevel 1 (
        echo ERROR: No se pudo renombrar SoftwareDistribution (permiso denegado o en uso)
    ) else (
        echo Carpeta SoftwareDistribution renombrada exitosamente
    )
) else (
    echo ERROR: Carpeta SoftwareDistribution no encontrada
)
pause

REM Renombrar catroot2
cd %systemroot%\System32
if exist catroot2 (
    ren catroot2 catroot2.old
    if errorlevel 1 (
        echo ERROR: No se pudo renombrar catroot2 (permiso denegado o en uso)
    ) else (
        echo Carpeta catroot2 renombrada exitosamente
    )
) else (
    echo ERROR: Carpeta catroot2 no encontrada
)
pause

REM ==========================================
REM PASO 4: REINICIAR SERVICIOS
REM ==========================================
echo.
echo [4/4] Reiniciando servicios...
echo.

net start wuauserv
echo Servicio Windows Update reiniciado
pause

net start cryptsvc
echo Servicio de Criptografía reiniciado
pause

net start bits
echo Servicio BITS reiniciado
pause

sc start msiserver
echo Servicio Instalador de Windows reiniciado
pause

net start spooler
echo Cola de Impresión reiniciada
pause

REM ==========================================
REM FINALIZACIÓN
REM ==========================================
echo.
echo ==========================================
echo PROCESO COMPLETADO EXITOSAMENTE
echo ==========================================
echo.
echo Windows Update ha sido reiniciado completamente.
echo Las carpetas han sido renombradas y los servicios reiniciados.
echo.
pause
cls
exit
