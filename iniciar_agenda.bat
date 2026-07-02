@echo off
echo =======================================================
echo    Iniciando o Sistema de Agendamento de Entregas...
echo =======================================================
echo.

echo [1/2] Iniciando o servidor de banco de dados (CSV)...
start /MIN "Servidor Entregas" cmd /c "cd server && node index.js"

echo [2/2] Iniciando a interface do usuario...
start /MIN "Interface Entregas" cmd /c "cd frontend && npm run dev -- --host"

echo.
echo Tudo pronto! A agenda sera aberta no seu navegador.
echo Para que os outros setores acessem, eles devem usar o IP desta maquina.
echo Exemplo: http://SEU-IP-AQUI:5200
echo.
timeout /t 5
start http://localhost:5200

:: Fecha a janela principal do CMD
exit
