# Интеграция: CMS → историческая БД → Report API

Учебный проект по курсу «Интеграция систем, разработка интеграционных сервисов».
`studentId: student4`.

Интеграционное приложение на **n8n** синхронизирует три системы:

1. **CMS** - хранит только текущий остаток деталей на складе, историю не ведёт.
2. **Историческая БД** (PostgreSQL, реализована в этом проекте) - хранит все детали, включая вышедшие из оборота, и обновляет данные при изменениях в CMS.
3. **Report API** - принимает CSV с текущим состоянием исторической БД.

CMS и Report API эмулируются учебным API: `http://92.255.174.57:8080` (Swagger: `/swagger-ui/index.html`).

## Архитектура

```
┌────────────────┐
│ Manual Trigger │
└───────┬────────┘
        ▼
┌────────────────┐      конфиг: apiBaseUrl, studentLogin, studentPassword
│  Environment   │
└───────┬────────┘
        ▼
┌─────────────────────┐   CREATE TABLE IF NOT EXISTS parts_history (...)
│ Ensure History Table│
└───────┬─────────────┘
        ▼
┌─────────────────────┐   GET /cms/spares?page=N&size=10 (BasicAuth)
│ Fetch All CMS Pages │   цикл, пока страница не окажется пустой
└───────┬─────────────┘
        ▼
┌─────────────────────┐   spareCode → part_code и т.д., дедуп по part_code
│   Normalize Fields  │
└───────┬─────────────┘
        ▼
┌─────────────────────┐   upsert по part_code
│    Upsert Parts     │
└───────┬─────────────┘
        ▼
┌─────────────────────────┐  собираем все part_code из этой выгрузки
│Build Current Codes List │
└───────┬─────────────────┘
        ▼
┌─────────────────────────────┐  UPDATE ... SET active_in_cms=false
│Mark Parts Missing From CMS  │  WHERE part_code <> ALL(codes)
└───────┬─────────────────────┘
        ▼
┌──────────────────────┐   SELECT * FROM parts_history ORDER BY part_code
│ Select Current State │
└───────┬──────────────┘
        ▼
┌─────────────────┐   UTF-8, разделитель ';', без заголовка
│    Build CSV    │
└───────┬─────────┘
        ▼
┌──────────────────────┐   POST /auth/token
│ Request Access Token │
└───────┬──────────────┘
        ▼
┌─────────────────────┐   POST /report/csv, Authorization: Bearer <token>
│   Send Report CSV   │
└─────────────────────┘
```

### Поток 1. CMS → историческая БД

1. `Fetch All CMS Pages` листает `GET /cms/spares` (BasicAuth, `page`/`size`, максимум 10 на страницу) до первой пустой страницы — так гарантируется, что ни одна деталь не потеряется из-за пагинации.
2. Если CMS вернула 0 деталей — синхронизация прерывается с ошибкой. Это защита: без этой проверки пустой ответ CMS (например, временный сбой) привёл бы к тому, что все детали в БД пометились бы как пропавшие.
3. `Normalize Fields` приводит поля CMS (`spareCode`, `spareName`, ...) к колонкам БД (`part_code`, `part_name`, ...) и убирает дубли по `part_code`.
4. `Upsert Parts` вставляет новые и обновляет существующие записи одним запросом (`upsert` по `part_code`).
5. `Mark Parts Missing From CMS` помечает `active_in_cms = false` все детали, которых не было в списке `part_code` из текущей выгрузки. Записи **не удаляются** — так сохраняется полная история.

### Поток 2. Историческая БД → CSV → Report API

1. `Select Current State` выбирает из БД **все** записи, включая неактивные.
2. `Build CSV` собирает файл: без заголовка, разделитель `;`, перенос строки `\n`, кодировка UTF-8, с экранированием полей, где встречаются `;`, `"` или перенос строки.
3. `Request Access Token` получает свежий Bearer-токен (`POST /auth/token`) непосредственно перед отправкой — отдельно от CMS-потока, так как токен нужен только для Report API.
4. `Send Report CSV` отправляет файл в `POST /report/csv` с заголовком `Authorization: Bearer <token>` и `Content-Type: text/csv`.

Ответ Report API содержит `studentId`, `result`, `lastSyncAt`, `lastSyncMessage`, `period`.

## Схема таблицы `parts_history`

| Колонка | Тип | Назначение |
| --- | --- | --- |
| `part_code` | `text`, PK | `spareCode` из CMS |
| `part_name` | `text` | название детали |
| `part_description` | `text` | описание |
| `part_type` | `text` | тип |
| `part_status` | `text` | статус |
| `part_price` | `text` | цена, хранится строкой как пришла из CMS |
| `part_quantity` | `integer` | количество |
| `cms_updated_at` | `text` | `updatedAt` из CMS как строка |
| `active_in_cms` | `boolean` | `false`, если деталь пропала из текущей выгрузки CMS |
| `first_seen_at` | `timestamptz` | когда деталь впервые попала в БД |
| `last_synced_at` | `timestamptz` | когда деталь последний раз обновлялась из CMS |

## Принятые решения

- **Цена и дата это строки.** Храним как пришло из CMS, чтобы избежать потерь точности и расхождений при автопроверке точности данных.
- **Историчность без удаления.** Пропавшие из CMS детали помечаются `active_in_cms = false`, а не удаляются, вся история остаётся в БД.
- **Пометка пропавших реализуется через множество кодов.** После каждой выгрузки собирается список `part_code`, которые  встреченных в CMS в этом запуске, и всё, чего нет в этом списке, помечается неактивным (`part_code <> ALL(...)`). Это исключает любые проблемы с рассинхроном часов или длительностью выполнения запроса.
- **Защита от пустой выгрузки.** Если CMS вернула 0 деталей, синхронизация прерывается до какой-либо записи в БД.
- **Полная пагинация.** Цикл идёт до первой пустой страницы, а не до первой неполной так не теряются граничные случаи.
- **Токен запрашивается отдельно и непосредственно перед отправкой в Report API**, а не в начале всего workflow, срок его жизни короткий, и CMS всё равно требует не Bearer, а BasicAuth.

## Структура репозитория

```
integration/
├── db
    ├── init.sql # Инициализация БД
    ├── parts_history_period1.sql # Дамп 1 периода
    ├── parts_history_period2.sql # Дамп 2 периода
├── README.md
├── n8n-integration.json     # workflow для импорта в n8n
├── schema.sql                # схема таблицы parts_history
├── docker-compose.yaml       # n8n + PostgreSQL для локального запуска
```

## Запуск

```bash
docker compose up -d
```

n8n откроется на `http://localhost:5678`, PostgreSQL — на `localhost:5433` (внутри docker-сети доступен по имени сервиса `postgres` и порту `5432`).

> Важно: переменные `POSTGRES_USER`/`POSTGRES_PASSWORD` в `docker-compose.yaml` применяются только при **первой** инициализации volume с данными Postgres. Если меняете пароль в файле уже после первого запуска, то обновите его и в самой базе:
>
> ```bash
> docker exec -it $(docker ps -qf "name=postgres") psql -U integration_user -d integration_db \
>   -c "ALTER USER integration_user WITH PASSWORD 'ваш_новый_пароль';"
> ```

### Настройка n8n

1. Зайдите на `http://localhost:5678`, создайте локальный аккаунт.
2. **Credentials → Create credential → Postgres**:
   - Host: `postgres` (имя сервиса в docker-сети, не `localhost`)
   - Database: `integration_db`
   - User: `integration_user`
   - Password: ваш пароль из `docker-compose.yaml`
   - Port: `5432`
3. Создайте workflow и выберите **Import from file** → `n8n-integration.json`.
4. В узле **Environment** впишите свой логин и пароль к учебному API. **Не коммитьте их в репозиторий**  перед экспортом workflow верните плейсхолдер.
5. В узлах **Ensure History Table**, **Upsert Parts**, **Mark Parts Missing From CMS**, **Select Current State** выберите созданный Postgres-credential.
6. Нажмите **Execute workflow**.

### Проверка

```sql
SELECT count(*) FROM parts_history;
SELECT count(*) FROM parts_history WHERE active_in_cms = false;
```

Оценку по полноте синхронизации можно посмотреть через Swagger: `GET /students/{studentId}/results`.
