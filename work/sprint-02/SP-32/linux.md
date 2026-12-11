# S2-01 · Вариант 3.2 (SP-32)

## Матрица

Ресурс: `/opt/pm01-s2/status.txt` (`unit=SP-32`), владелец `s2operator:s2readers`, права `640`.
Каталог `/opt/pm01-s2`: `root:root`, `755`.

| Субъект | Чтение | Запись | Вход в каталог |
|---|---|---|---|
| s2operator (владелец) | Разрешено | Разрешено | Разрешено |
| s2guest (не в s2readers) | Разрешено | Отказ | Разрешено |
| Члены s2readers | Разрешено | Отказ | Разрешено |

## Команды

    sudo groupadd -f s2readers
    sudo useradd -m -s /bin/bash s2operator
    sudo useradd -m -s /bin/bash s2guest
    sudo mkdir -p /opt/pm01-s2
    echo 'unit=SP-32' | sudo tee /opt/pm01-s2/status.txt
    sudo chown s2operator:s2readers /opt/pm01-s2/status.txt
    sudo chmod 755 /opt/pm01-s2
    sudo chmod 640 /opt/pm01-s2/status.txt

## Проверка доступа

    sudo -u s2operator cat /opt/pm01-s2/status.txt        # unit=SP-32, exit=0
    sudo -u s2operator bash -c 'echo test >> /opt/pm01-s2/status.txt'  # exit=0
    sudo -u s2guest cat /opt/pm01-s2/status.txt           # Permission denied, exit=1
    sudo -u s2guest bash -c 'echo test >> /opt/pm01-s2/status.txt'     # Permission denied, exit=1
 
## ACL 

    sudo setfacl -m u:s2guest:r-- /opt/pm01-s2/status.txt
    getfacl /opt/pm01-s2/status.txt                       # user:s2guest:r--
    sudo -u s2guest cat /opt/pm01-s2/status.txt           # unit=SP-32, exit=0
    sudo setfacl -x u:s2guest /opt/pm01-s2/status.txt
    sudo -u s2guest cat /opt/pm01-s2/status.txt           # Permission denied, exit=1

## check-service.sh

    ./check-service.sh http://127.0.0.1:8080/status.txt   # OK: HTTP 200, exit=0
    ./check-service.sh http://127.0.0.1:8080/nonexsistent # ERROR: HTTP 404, exit=1