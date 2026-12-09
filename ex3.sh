#!/bin/bash

cat /etc/hosts | while read -r ip nume aliasuri; do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    if [[ "$ip" == "127.0.0.1" || "$ip" == "127.0.1.1" || "$ip" == "::1" || "$ip" == ff* || "$ip" == fe00* ]]; then
        continue
    fi

    dns_ip=$(nslookup "$nume" 8.8.8.8 2>/dev/null | awk '/^Name:/{flag=1; next} flag && /^Address:/{print $2; exit}')

    if [[ -n "$dns_ip" && "$dns_ip" != "$ip" ]]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
