#!/bin/sh
# Вхід у контейнер Home Keeper: за потреби — сертифікат свого брокера, далі сама програма.
set -eu

# Власний центр сертифікації брокера, якщо його змонтовано. Сховище довірених
# сертифікатів образу не змінюється: береться його копія в /tmp, до неї
# додається сертифікат, і лише служба в цьому контейнері довіряє їй.
if [ -f /etc/homekeeper/ca.crt ]; then
    store=/tmp/homekeeper-cacerts
    cp "$JAVA_HOME/lib/security/cacerts" "$store"
    chmod 600 "$store"
    keytool -importcert -noprompt -keystore "$store" -storepass changeit \
        -alias homekeeper-local -file /etc/homekeeper/ca.crt >/dev/null 2>&1
    export HOMEKEEPER_OPTS="${HOMEKEEPER_OPTS:-} -Djavax.net.ssl.trustStore=$store"
fi

# `docker run <образ> doctor` і `docker run <образ> homekeeper doctor` — та сама команда.
if [ "${1:-}" = homekeeper ]; then
    shift
fi
exec homekeeper "$@"
