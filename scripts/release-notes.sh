#!/usr/bin/env bash
# Печатает текст релиза (Markdown):  release-notes.sh <версия> <ревизия> <тег upstream>
set -euo pipefail
ver="$1"; rel="$2"; up="$3"
cat << 'EOF2' | sed -e "s|@VER@|$ver|g" -e "s|@REL@|$rel|g" -e "s|@UP@|$up|g"
Пакеты opera-proxy **@VER@-r@REL@** (бинарник собран из [Alexey71/opera-proxy](https://github.com/Alexey71/opera-proxy) @UP@).

После установки откройте LuCI -> Службы -> Opera Proxy.

Версия с несколькими именованными инстансами: каждая секция `service` в `/etc/config/opera-proxy` - отдельный инстанс, и он запускается только при `option enabled '1'`. При обновлении с одноинстансной версии секция `main` без этой опции останется выключенной: включите её флажком в LuCI. Если вы ставили пакет `opera-proxy` из другого репозитория, формат конфигурации и init-файл здесь другие - рекомендуется удалить предыдущую установку полностью.

Контрольные суммы: `SHA256SUMS`.

EOF2
