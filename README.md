# Monitoring Script

## Описание
Скрипт мониторит процесс test в Linux:
- Проверяет, запущен ли процесс.
- Стучится по HTTPS на https://test.com/monitoring/test/api.
- Пишет в лог /var/log/monitoring.log, если процесс перезапущен или сервер недоступен.

## Установка

1. Скопировать скрипт и юниты на сервер:
sudo cp monitor.sh /usr/local/bin/
sudo cp monitoring.service /etc/systemd/system/
sudo cp monitoring.timer /etc/systemd/system/

2. Сделать скрипт исполняемым:
sudo chmod +x /usr/local/bin/monitor.sh

3. Перезагрузить systemd и активировать таймер:
sudo systemctl daemon-reload
sudo systemctl enable --now monitoring.timer

4. Проверка логов:
tail -f /var/log/monitoring.log

## Проверка вручную
sudo /usr/local/bin/monitor.sh
