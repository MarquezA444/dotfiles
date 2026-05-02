# Hyprland Syntax Guide (v0.54.3+)

Este documento sirve como guía de referencia para mantener la configuración de Hyprland compatible con la versión **v0.54.3** y superiores. Si eres una IA trabajando en este repositorio, por favor sigue estas reglas de sintaxis para evitar errores de carga.

## 1. Decoración y Sombras (Shadows)
Las sombras ya no son propiedades directas de `decoration`. Ahora deben ir en su propio sub-bloque.

**Sintaxis Correcta:**
```hyprlang
decoration {
    shadow {
        enabled = true
        range = 4
        render_power = 3
        color = rgba(1a1a1aee)
    }
}
```
*   *Evitar:* `drop_shadow`, `shadow_range`, `col.shadow` (Deprecados/No existen).

## 2. Reglas de Ventana (Window Rules)
Se prefiere la **Sintaxis Unificada**. El comando `windowrulev2` está marcado como deprecado en esta versión.

**Sintaxis Correcta:**
```hyprlang
windowrule = match:class ^(REGEX)$, [REGLA] [VALOR]
```
Ejemplos:
*   `windowrule = match:class ^(kitty)$, opacity 0.9 0.8`
*   `windowrule = match:class ^(kitty)$, border_color rgba(ffffffff) rgba(ffffff44) 45deg`
*   `windowrule = match:float true, border_size 0`
*   `windowrule = match:title ^(.*YouTube.*)$, float`

*   *Nota:* Para reglas de capas (Waybar, etc.), usa `layerrule`.

## 3. Blur (Desenfoque)
El desenfoque también reside en su propio sub-bloque dentro de `decoration`.

**Sintaxis Correcta:**
```hyprlang
decoration {
    blur {
        enabled = true
        size = 8
        passes = 2
        new_optimizations = true
        # ignore_alpha solo es para layerrule, no usar aquí para ventanas
    }
}
```

## 4. Colores y Gradientes
Los colores usan el formato `rgba(RRGGBBAA)` o `rgb(RRGGBB)`. Los gradientes se definen pasando múltiples colores seguidos de un ángulo.

**Ejemplo:**
```hyprlang
col.active_border = rgba(c6a0f6ff) rgba(8bd5caff) 45deg
```

## 5. Herramientas de Verificación
Antes de finalizar cualquier cambio, **SIEMPRE** ejecuta el siguiente comando en la terminal para validar la sintaxis:

```bash
hyprctl configerrors
```
Si el comando no devuelve nada, la configuración es válida.

---
*Mantenido por Antigravity (Dotfiles Architect)*
