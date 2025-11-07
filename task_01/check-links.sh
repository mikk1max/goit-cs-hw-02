#!/bin/bash

urls=("https://google.com" "https://facebook.com" "https://twitter.com" "https://example.com" "https://non-existent-domain-123456789.com")

log_file="${PWD}/task_01/website_status.log"

# Очищуємо файл логів перед початком нової перевірки
> "$log_file"

echo "Розпочинаю перевірку доступності вебсайтів..."

for url in "${urls[@]}"; do
    
    # -L: слідувати за редиректами (критерій прийняття)
    # -s: тихий режим (не показувати прогрес)
    # -o /dev/null: відкинути тіло відповіді, нам потрібен лише статус
    # -w "%{http_code}": вивести лише кінцевий HTTP статус-код
    http_code=$(curl -s -o /dev/null -w "%{http_code}" -L "$url")

    if [ "$http_code" -eq 200 ]; then
        echo "$url is UP" >> "$log_file"
    else
        echo "$url is DOWN" >> "$log_file"
    fi
done

echo "Перевірку завершено."
echo "Результати записано у файл: $log_file"

echo -e "\n--- Вміст $log_file ---"
cat "$log_file"
echo "--------------------------"


exit 0