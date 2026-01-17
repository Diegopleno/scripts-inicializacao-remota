#!/bin/bash

# Configurações
USUARIO="diego"   # Substitua pelo usuário que você usa no SSH
HOST="desktopD"  # IP ou hostname do servidor Windows
CAMINHO_BAT="F:\\scripts\\inicializar.bat"  # Use barras duplas \\ para escapar corretamente

# Executa o batch remotamente
ssh ${USUARIO}@${HOST} "cmd /c ${CAMINHO_BAT}"

# Verifica se houve erro
if [ $? -eq 0 ]; then
    echo "Banco Oracle inicializado com sucesso."
else
    echo "Erro ao inicializar o banco Oracle."
fi
