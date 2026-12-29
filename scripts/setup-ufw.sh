#!/usr/bin/env bash
set -euo pipefail

# set -e: если любая команда вернёт ошибку, скрипт остановится.
# set -u: ошибка, если используется неопределённая переменная.
# set -o pipefail: ошибка, если падает любая часть конвейера (|).

echo ">>> Настройка UFW: политика deny by default..."
sudo ufw default deny incoming

echo ">>> Настройка UFW: разрешение SSH (порт 22)..."
sudo ufw allow 22/tcp comment 'SSH'

echo ">>> Включение фаервола..."
# --force нужен, чтобы не спрашивать подтверждение "y/n" при автоматизации
sudo ufw --force enable

echo ">>> Готово! Статус UFW:"
sudo ufw status verbose
