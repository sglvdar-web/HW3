# Docker BI Homework

Проект состоит из двух Docker-контейнеров: генератор CSV-данных (Python) и аналитик данных (Node.js). Данные хранятся локально на хосте через монтирование томов.

## Структура проекта

```
project/
├── generator/
│   ├── Dockerfile
│   └── generate.py
├── reporter/
│   ├── Dockerfile
│   ├── report.js
│   └── package.json
├── data/
├── local_data/
├── run.sh
└── README.md
```

## Быстрый старт

```bash
chmod +x run.sh

# 1. Собрать образы
./run.sh build_generator
./run.sh build_reporter

# 2. Сгенерировать данные
./run.sh run_generator

# 3. Сформировать отчёт
./run.sh run_reporter
```

После этого в папке `data/` появятся `data.csv` и `report.html`.

## Все команды

| Команда | Описание |
|---|---|
| `build_generator` | Собрать образ генератора |
| `run_generator` | Запустить генератор, создаёт `data/data.csv` |
| `create_local_data` | Создать `data.csv` локально в `local_data/` (без Docker) |
| `build_reporter` | Собрать образ аналитика |
| `run_reporter` | Запустить аналитик, создаёт `data/report.html` |
| `structure` | Показать структуру проекта |
| `clear_data` | Удалить все `.csv` и `.html` из `data/` |
| `inside_generator` | Показать содержимое `/data` внутри контейнера генератора |
| `inside_reporter` | Показать содержимое `/data` внутри контейнера аналитика |
| `report_server` | Запустить веб-сервер на порту 8080 |

## Просмотр отчёта через GitHub Codespaces

Цепочка: браузер → Codespaces (прокси) → хост Codespaces → контейнер nginx → `report.html`.

1. Убедитесь, что `data/report.html` уже создан (`./run.sh run_reporter`).
2. Запустите веб-сервер:
   ```bash
   ./run.sh report_server
   ```
   Это запускает контейнер `nginx:alpine`, который монтирует папку `data/` как статические файлы и слушает порт `8080` внутри контейнера. Ключ `-p 8080:80` пробрасывает его на порт `8080` хоста Codespaces.

3. В VS Code (Codespaces) откройте вкладку **Ports** (нижняя панель).
4. Нажмите **Add Port** → введите `8080` → нажмите Enter.
5. Codespaces автоматически создаст публичный URL вида:
   `https://<your-codespace-name>-8080.app.github.dev`
6. Перейдите по этому URL + `/report.html`:
   `https://<your-codespace-name>-8080.app.github.dev/report.html`

Отчёт откроется в вашем браузере.
