#!/bin/bash

# Script corregido para instalar el tema Catppuccin Macchiato en SDDM
# Creado por Antigravity para Marquez

echo "--- Iniciando reparación e instalación del tema SDDM ---"

# 1. Instalar dependencias
echo "[1/4] Instalando dependencias de Qt..."
if command -v pacman &> /dev/null; then
    sudo pacman -S --needed --noconfirm qt6-svg qt6-declarative qt5-quickcontrols2 wget unzip
fi

# 2. Descargar el tema
echo "[2/4] Descargando tema..."
TEMP_DIR=$(mktemp -d)
cd $TEMP_DIR
wget -q --show-progress https://github.com/catppuccin/sddm/releases/download/v1.1.1/catppuccin-macchiato-mauve-sddm.zip

# 3. Instalar en el sistema (con carpeta propia)
echo "[3/4] Instalando en /usr/share/sddm/themes/catppuccin-macchiato-mauve-sddm/..."
sudo mkdir -p /usr/share/sddm/themes/catppuccin-macchiato-mauve-sddm
sudo unzip -o catppuccin-macchiato-mauve-sddm.zip -d /usr/share/sddm/themes/catppuccin-macchiato-mauve-sddm/

# 4. Configurar como predeterminado
echo "[4/4] Configurando /etc/sddm.conf.d/theme.conf..."
sudo mkdir -p /etc/sddm.conf.d
echo -e "[Theme]\nCurrent=catppuccin-macchiato-mauve-sddm" | sudo tee /etc/sddm.conf.d/theme.conf

echo "--------------------------------------------------------"
echo "¡LISTO! Ahora SDDM debería reconocer el tema correctamente."
echo "--------------------------------------------------------"
