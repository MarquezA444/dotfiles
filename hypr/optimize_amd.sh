#!/bin/bash

# Comprobar si se ejecuta como root
if [ "$EUID" -ne 0 ]; then
  echo "Por favor, ejecuta este script con sudo."
  exit 1
fi

echo "--- Iniciando optimizaciones AMD ---"

# 1. Instalar paquetes
echo "[1/5] Instalando utilidades de video..."
pacman -S --noconfirm libva-utils mesa-vdpau

# 2. Configurar Early KMS en mkinitcpio.conf
echo "[2/5] Configurando Early KMS (amdgpu)..."
sed -i 's/^MODULES=(/MODULES=(amdgpu /' /etc/mkinitcpio.conf
# En caso de que estuviera vacío y sin espacio inicial
sed -i 's/^MODULES=()/MODULES=(amdgpu)/' /etc/mkinitcpio.conf

# 3. Configurar parámetros del kernel
echo "[3/5] Configurando parámetros del kernel (ppfeaturemask)..."
if ! grep -q "amdgpu.ppfeaturemask" /etc/kernel/cmdline; then
    sed -i 's/$/ amdgpu.ppfeaturemask=0xffffffff/' /etc/kernel/cmdline
fi

# 4. Regenerar UKI
echo "[4/5] Regenerando imágenes del sistema (esto puede tardar un momento)..."
mkinitcpio -P

# 5. Ajustar EPP del CPU
echo "[5/5] Ajustando preferencia de energía a 'performance'..."
for cpu in /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference; do
    echo "performance" > "$cpu"
done

echo "--- ¡Optimización completada con éxito! ---"
echo "Nota: El ajuste del CPU es temporal para esta sesión. Se recomienda reiniciar para aplicar los cambios de kernel."
