#!/bin/bash

BASE="$HOME/EPNro1"
ENTRADA="$BASE/entrada"
SALIDA="$BASE/salida"
PROCESADO="$BASE/procesado"

if [ -z "$FILENAME" ]; then
    FILENAME="alumnos"
fi

OUTPUT="$SALIDA/$FILENAME.txt"

touch "$OUTPUT"

while true; do
    for archivo in "$ENTRADA"/*.txt; do
        if [ -f "$archivo" ]; then

           cat "$archivo" >> "$OUTPUT"
           mv "$archivo" "$PROCESADO"

        fi
    done

    sleep 5
done
