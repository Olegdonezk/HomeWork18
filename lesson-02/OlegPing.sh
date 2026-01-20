read -p "Введите адрес для пинга: " HOST

FAILS=0

while true; do
    OUT=$(ping -c 1 -W 1 "$HOST" 2>/dev/null)

    if [ $? -ne 0 ]; then
        ((FAILS++))
        echo "❌ Пинг не удался ($FAILS)"

        if [ "$FAILS" -ge 3 ]; then
            echo "⚠️ 3 последовательных неудачных пинга!"
        fi
    else
        FAILS=0

        TIME=$(echo "$OUT" | grep time= | sed -E 's/.*time=([0-9.]+).*/\1/')
        echo "✅ Ping: $TIME ms"

        if (( $(echo "$TIME > 100" | bc -l) )); then
            echo "⚠️ Время пинга превышает 100 мс!"
        fi
    fi

    sleep 1
done

