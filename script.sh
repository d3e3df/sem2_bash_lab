#!/bin/bash

SUFFIX="$1"  
PREFIX="$2"  

if [ -z "$SUFFIX" ] || [ -z "$PREFIX" ]; then
    echo "Ошибка: укажи суффикс и префикс"
    echo "Пример: ./script.sh suf pref"
    exit 1
fi

for file in *"$SUFFIX"; do
    if [ -f "$file" ]; then
        mv "$file" "$PREFIX$file"
        echo "Переименован: $file -> $PREFIX$file"
    fi
done