#!/usr/bin/env bash

echo "AnimeAniwhere Loading...."

cd "$(dirname "$0")/.." ||  {
   echo "Loading error" >&2
   exit 1
}

trap 'kill $(jobs -pr) 2>/dev/null' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

for service in services/*/; do
    if [ -f "${service}pom.xml" ]; then
        echo "Starting ${service}..."
        ./mvnw -pl "${service%/}" spring-boot:run &
    fi
done

wait