#!/bin/bash

# Цветовое оформление
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Ассоциативный массив с категориями и доменами
declare -A SERVICES=(
    # Мессенджеры и связь
    ["api.telegram.org"]="Telegram API"
    ["t.me"]="Telegram Links"
    # Разработка и репозитории
    ["registry-1.docker.io"]="Docker Hub"
    ["github.com"]="GitHub"
    ["npmjs.com"]="NPM Registry"
    # Искусственный интеллект
    ["chatgpt.com"]="OpenAI ChatGPT"
    ["claude.ai"]="Anthropic Claude"
    ["gemini.google.com"]="Google Gemini"
    # Социальные сети и медиа
    ["youtube.com"]="YouTube"
    ["instagram.com"]="Instagram"
    ["facebook.com"]="Facebook"
    ["twitter.com"]="X (Twitter)"
    ["tiktok.com"]="TikTok"
    ["linkedin.com"]="LinkedIn"
    ["medium.com"]="Medium"
    # Стриминг и музыка
    ["netflix.com"]="Netflix"
    ["spotify.com"]="Spotify"
    # Полезные инструменты и дизайн
    ["notion.so"]="Notion"
    ["canva.com"]="Canva"
    ["pinterest.com"]="Pinterest"
    ["shutterstock.com"]="Shutterstock"
    # Крипта и финансы
    ["binance.com"]="Binance"
    # Базовые сервисы (для сравнения)
    ["google.com"]="Google Search"
    ["wikipedia.org"]="Wikipedia"
    ["microsoft.com"]="Microsoft"
)

echo -e "${BOLD}Начало параллельной проверки доступности сервисов...${NC}\n"

# Временный файл для сбора результатов из фоновых процессов
TEMP_FILE=$(mktemp)

# Функция для проверки одного домена
check_domain() {
    local domain=$1
    local name=$2
    if curl -o /dev/null -s --connect-timeout 3 "https://$domain"; then
        printf "✅ %-25s (%-25s) - ${GREEN}ДОСТУПЕН${NC}\n" "$name" "$domain" >> "$TEMP_FILE"
    else
        printf "❌ %-25s (%-25s) - ${RED}ЗАБЛОКИРОВАН${NC}\n" "$name" "$domain" >> "$TEMP_FILE"
    fi
}

# Запуск проверок в фоне
for domain in "${!SERVICES[@]}"; do
    check_domain "$domain" "${SERVICES[$domain]}" &
done

# Ожидание завершения всех фоновых процессов
wait

# Сортировка результатов по имени сервиса для красивого вывода
sort -k 2 "$TEMP_FILE"

# Удаление временного файла
rm "$TEMP_FILE"

echo -e "\n${BOLD}Проверка завершена.${NC}"
