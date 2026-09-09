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

echo -e "${BOLD}Начало проверки доступности сервисов...${NC}\n"

# Перебор элементов массива
for domain in "${!SERVICES[@]}"; do
    name=${SERVICES[$domain]}
    
    # Проверка через curl с таймаутом 3 секунды
    if curl -o /dev/null -s --connect-timeout 3 "https://$domain"; then
        printf "✅ %-25s (%-25s) - ${GREEN}ДОСТУПЕН${NC}\n" "$name" "$domain"
    else
        printf "❌ %-25s (%-25s) - ${RED}ЗАБЛОКИРОВАН${NC}\n" "$name" "$domain"
    fi
done

echo -e "\n${BOLD}Проверка завершена.${NC}"
