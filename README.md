# Home Keeper

**Веб-пульт:** https://taras-prog-byte.github.io/home-keeper-web/ — відкрийте в Safari і додайте на початковий екран («Поділитися» → «На початковий екран»).

**Застосунки:** [останній реліз](https://github.com/Taras-prog-byte/home-keeper-web/releases/latest) —

- `HomeKeeper-<версія>.apk` — для телефона вдома, біля станцій;
- `HomeKeeper-Pult-<версія>.apk` — пульт для іншого телефона на Android;
- `HomeKeeper-PC-<версія>.exe` — агент Home Keeper для Windows.

**Сервер для Linux** (Raspberry Pi, міні-ПК) робить те саме, що телефон удома, — докладно в [server/README.md](server/README.md):

- образ Docker `ghcr.io/taras-prog-byte/home-keeper-server`, приклад запуску — [server/compose.yml](server/compose.yml);
- архів `homekeeper-<версія>.tar` у релізах `server-v…` — для запуску без Docker, через systemd.

У файлах немає жодних ключів: кожен налаштовує свій дім сам.

Here only built files are kept, generated from the private repository; nothing is edited by hand.
