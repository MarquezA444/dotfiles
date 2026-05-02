#!/bin/bash

# Archivo de estado para saber si el modo juego está activo
STATE_FILE="/tmp/hypr_gamemode_active"

if [ ! -f "$STATE_FILE" ]; then
    # ACTIVAR MODO JUEGO
    # 1. CPU a Performance
    echo "performance" | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference > /dev/null
    
    # 2. Desactivar efectos de Hyprland para máxima fluidez
    hyprctl --batch "\
        keyword animations:enabled 0;\
        keyword decoration:drop_shadow 0;\
        keyword decoration:blur:enabled 0;\
        keyword general:gaps_in 0;\
        keyword general:gaps_out 0;\
        keyword general:border_size 1"
    
    notify-send -u critical -i /home/marquez/.config/hypr/scripts/amd_logo.png "Modo Juego ACTIVADO" "Rendimiento máximo, efectos visuales reducidos."
    touch "$STATE_FILE"
else
    # DESACTIVAR MODO JUEGO
    # 1. CPU a Balance (Ahorro/Normal)
    echo "balance_performance" | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference > /dev/null
    
    # 2. Reestablecer efectos de Hyprland (ajusta estos valores a tu gusto)
    hyprctl reload
    
    notify-send -u low -i /home/marquez/.config/hypr/scripts/amd_logo.png "Modo Juego DESACTIVADO" "Sistema en modo normal."
    rm "$STATE_FILE"
fi
