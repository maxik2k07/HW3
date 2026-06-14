### Домашнее задание №3. Docker. Bash

Тема данных — одежда высокой моды.

Проект состоит из двух контейнеров, которые работают с общими данными
в папке `data/`:

- **генератор** (`generator/`) — генерирует таблицу `data/data.csv`;
- **аналитик** (`reporter/`) — читает `data.csv` и строит HTML-отчёт
  `data/report.html`.

Ключевая идея: данные хранятся **на хосте** (в папке `data/`), а не
внутри контейнеров. Контейнеры запускаются, делают свою работу и
удаляются, а файлы остаются на компьютере. Это достигается через монтирование
папки хоста внутрь контейнера (см. раздел «Дополнительная документация»).

## Команды (`run.sh`)

| Команда | Что делает |
|---|---|
| `./run.sh build_generator` | собрать образ генератора |
| `./run.sh run_generator` | создать `data/data.csv` |
| `./run.sh create_local_data` | создать `local_data/data.csv` без Docker (отладка) |
| `./run.sh build_reporter` | собрать образ аналитика |
| `./run.sh run_reporter` | создать `data/report.html` |
| `./run.sh structure` | показать дерево проекта |
| `./run.sh clear_data` | удалить `.csv` и `.html` из `data/` |
| `./run.sh inside_generator` | показать `/data` изнутри контейнера генератора |
| `./run.sh inside_reporter` | показать `/data` изнутри контейнера аналитика |

Перед первым запуском нужно прописать: `chmod +x run.sh`.

## Дополнительная документация
- **Bind-mount** (`-v "$(pwd)/data:/data"`) — монтирование папки хоста
  внутрь контейнера. Используется в `run_generator`, `run_reporter`,
  `inside_generator`, `inside_reporter`.
  https://docs.docker.com/storage/bind-mounts/

- **`chmod +x`** — выдача файлу права на исполнение, чтобы работало `./run.sh`.
  https://man7.org/linux/man-pages/man1/chmod.1.html

- **`$(...)`** — подстановка результата команды (`$(pwd)` = текущий путь),
  нужна для воспроизводимости на любом компьютере.
  https://www.gnu.org/software/bash/manual/bash.html#Command-Substitution

- **`case ... esac`** — выбор ветки по значению `$1` в `run.sh`.
  https://www.gnu.org/software/bash/manual/bash.html#Conditional-Constructs
