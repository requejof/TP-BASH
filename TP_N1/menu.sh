#!/bin/bash

if [ "$1" == "-d" ]; then
    echo "Eliminando entorno..."

    pkill -f consolidar.sh 2>/dev/null
    rm -rf "$HOME/EPNro1"

    echo "Entorno eliminado"
    exit 0
fi 

if [ -z "$FILENAME" ]; then
    echo "FILENAME no definido. Usando valor por defecto: alumnos"
    FILENAME="alumnos"
fi

while true; do
    echo "------ MENÚ ------"
    echo "1) Crear entorno"
    echo "2) Correr proceso"
    echo "3) Listar alumnos"
    echo "4) Top 10 notas"
    echo "5) Buscar por padrón"
    echo "6) Salir"

    read -p "Elegí una opción: " op

    case $op in
        1)
            mkdir -p "$HOME/EPNro1"/{entrada,salida,procesado}
    cp consolidar.sh "$HOME/EPNro1/"
    cp ejemplo_alumnos.txt "$HOME/EPNro1/entrada"
    echo "Entorno creado en $HOME/EPNro1"
            ;;
        2)
          if [ ! -f "$HOME/EPNro1/consolidar.sh" ]; then
            echo "Error: no existe consolidar.sh en $HOME/EPNro1"
        else
            bash "$HOME/EPNro1/consolidar.sh" &
            echo "Proceso ejecutándose en background"
        fi 
            ;;
        3)
            FILE="$HOME/EPNro1/salida/$FILENAME.txt"

    if [ -f "$FILE" ]; then
        sort -n "$FILE"
    else
        echo "El archivo no existe"
    fi
            ;;
        4)
            FILE="$HOME/EPNro1/salida/$FILENAME.txt"

    if [ -f "$FILE" ]; then
        sort -k5 -nr "$FILE" | head -10
    else
        echo "El archivo no existe"
    fi
            ;;
        5)
            FILE="$HOME/EPNro1/salida/$FILENAME.txt"

    if [ -f "$FILE" ]; then
        read -p "Ingrese padrón: " padron

        if grep -q "^$padron " "$FILE"; then
            grep "^$padron " "$FILE"
        else
            echo "No se encontró ningún alumno con ese padrón"
        fi
    else
        echo "El archivo no existe"
    fi
            ;;
        6)
            echo "Saliendo..."
            break
            ;;
        *)
            echo "Opción inválida"
            ;;
    esac
done

