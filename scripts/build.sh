#!/bin/bash
mkdir -p src/external

while IFS= read -r url || [ -n "$url" ]; do
  [[ -z "$url" || "$url" == !* ]] && continue
  
  domain=$(echo "$url" | cut -d'/' -f4)
  filename=$(basename "$url")
  local_name="${domain}-${filename}"
  
  echo "Downloading $local_name..."
  curl -L -sS --fail -o "src/external/$local_name" "$url"
done < ./sources/dns.txt

while IFS= read -r url || [ -n "$url" ]; do
  [[ -z "$url" || "$url" == !* ]] && continue
  
  domain=$(echo "$url" | cut -d'/' -f4)
  filename=$(basename "$url")
  local_name="${domain}-${filename}"
  
  echo "Downloading $local_name..."
  curl -L -sS --fail -o "src/external/$local_name" "$url"
done < ./sources/ubo.txt

mkdir -p subscriptions
        
flrender -i adblockrules=. templates/adblockrules-dns.template subscriptions/adblockrules-dns.txt
flrender -i adblockrules=. templates/adblockrules-ubo.template subscriptions/adblockrules-ubo.txt

fop -n subscriptions/