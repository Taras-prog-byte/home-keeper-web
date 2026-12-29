# Home Keeper для домашнього сервера

Те саме, що робить телефон удома, але на машині з Linux, яка завжди ввімкнена: Raspberry Pi,
міні-ПК, домашній сервер. Станції EcoFlow читаються через Bluetooth, пристрої Tuya — у домашній
мережі; сповіщення йдуть у Telegram і через Apprise; пульти під'єднуються так само, як до телефона.

## У Docker

Потрібен Linux із Docker і, для станцій EcoFlow, Bluetooth на самій машині (BlueZ).

1. Покладіть [compose.yml](compose.yml) у порожній каталог, наприклад `~/homekeeper`.
2. Запустіть і перевірте:

   ```sh
   docker compose up -d
   docker compose exec homekeeper homekeeper doctor
   ```

3. Налаштуйте — тими самими командами, що й без Docker, лише всередині контейнера:

   ```sh
   docker compose exec homekeeper homekeeper scan
   docker compose exec homekeeper homekeeper station add …
   docker compose exec homekeeper homekeeper telegram setup
   docker compose exec homekeeper homekeeper remote code
   ```

Дані — налаштування, журнал, історія — лежать у `./data` поруч із compose.yml. Журнал служби:
`docker compose logs -f homekeeper`; Docker сам складає його у файли й обмежує їх розмір
(блок `logging` у compose.yml). Якщо рядки потрібні як JSON — `HOMEKEEPER_LOG_FORMAT: json`.

Образ: `ghcr.io/taras-prog-byte/home-keeper-server` — для amd64, arm64 і arm/v7; позначки
`latest` і за версією. Його збирає [цей робочий процес](../.github/workflows/server-image.yml)
з архіву в релізі, за [Dockerfile](Dockerfile), що лежить і в самому архіві.

## Без Docker

Архів `homekeeper-<версія>.tar` — у [релізах](https://github.com/Taras-prog-byte/home-keeper-web/releases)
з позначкою `server-v…`. Потрібна Java 17 або новіша; усередині — README.md з усіма командами
та файл служби для systemd.

У файлах немає жодних ключів: кожен налаштовує свій дім сам.
