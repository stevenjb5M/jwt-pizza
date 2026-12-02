#!/usr/bin/env bash
# Keeps steady traffic on JWT Pizza so chaos shows up in metrics and alerts.
# Each loop: menu -> login -> order -> verify pizza at the factory -> logout.
# Any failure (and any followLinkToEndChaos link) is printed and saved to chaosLog.txt.
#
# Usage: ./loadTests/chaosTraffic.sh [serviceUrl]
# Needs: curl, jq

serviceUrl=${1:-https://pizza-service.jwtpizza.click}
factoryUrl=https://pizza-factory.cs329.click
logFile=chaosLog.txt
order='{"franchiseId":1,"storeId":1,"items":[{"menuId":1,"description":"Veggie","price":0.05}]}'

note() {
  echo "$(date -u +%H:%M:%S) $1" | tee -a "$logFile"
}

while true; do
  curl -s -o /dev/null "$serviceUrl/api/order/menu"

  loginResponse=$(curl -s -X PUT "$serviceUrl/api/auth" -H 'Content-Type: application/json' \
    -d '{"email":"d@jwt.com","password":"diner"}')
  token=$(echo "$loginResponse" | jq -r '.token')
  if [ "$token" = "null" ] || [ -z "$token" ]; then
    note "LOGIN FAILED: $loginResponse"
    sleep 10
    continue
  fi

  orderResponse=$(curl -s -w '\n%{http_code} %{time_total}' -X POST "$serviceUrl/api/order" \
    -H 'Content-Type: application/json' -H "Authorization: Bearer $token" -d "$order")
  orderBody=$(echo "$orderResponse" | head -n 1)
  orderStatus=$(echo "$orderResponse" | tail -n 1 | cut -d' ' -f1)
  orderSeconds=$(echo "$orderResponse" | tail -n 1 | cut -d' ' -f2)
  chaosLink=$(echo "$orderBody" | jq -r '.followLinkToEndChaos // empty' 2>/dev/null)

  if [ "$orderStatus" != "200" ]; then
    note "ORDER FAILED ($orderStatus, ${orderSeconds}s): $orderBody"
  else
    pizzaJwt=$(echo "$orderBody" | jq -r '.jwt')
    verifyStatus=$(curl -s -o /dev/null -w '%{http_code}' -X POST "$factoryUrl/api/order/verify" \
      -H 'Content-Type: application/json' -H "Authorization: Bearer $token" -d "{\"jwt\":\"$pizzaJwt\"}")
    if [ "$verifyStatus" != "200" ]; then
      note "PIZZA VERIFY FAILED ($verifyStatus) - bad pizza JWT from factory"
    else
      echo "$(date -u +%H:%M:%S) ok order ${orderSeconds}s"
    fi
  fi

  if [ -n "$chaosLink" ]; then
    note "CHAOS LINK FOUND: $chaosLink"
  fi

  curl -s -o /dev/null -X DELETE "$serviceUrl/api/auth" -H "Authorization: Bearer $token"
  sleep 10
done
