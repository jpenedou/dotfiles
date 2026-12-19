# Hyprland + DMS — configuración instalada

Base oficial: DMS `v2.0.0-41-g71417b7ca`, commit
`71417b7ca7574e1b341d5a553eb1f5532720c1d6`.

- [Plantillas de esta versión](https://github.com/duxlabs-dev/dux-shell/tree/71417b7ca7574e1b341d5a553eb1f5532720c1d6/core/internal/config/embedded)
- [Documentación de compositores](https://duxlabs.dev/docs/dankmaterialshell/compositors)
- [Documentación de setup](https://duxlabs.dev/docs/dankmaterialshell/cli-setup)

Se conservan los módulos y el aspecto base de DMS. Adaptaciones: terminal
kitty, teclado español, preferencias de entrada del perfil minikom y dos
monitores HDMI (secundario vertical a la izquierda). `Super+B` abre Firefox;
`Super+Return` abre kitty; `Super+Space` abre el lanzador.
El arranque usa la variante oficial sin systemd: `dms run`.

## Validar sin iniciar el escritorio

```sh
Hyprland --verify-config -c "$HOME/.config/hypr/hyprland.lua"
```

La validación de configuración pasa con Hyprland 0.57.2. No se ha probado
una sesión real: pantallas, atajos e integración DMS siguen pendientes de
verificación en ejecución.

## Activación y prueba

Instalada en `~/.config/hypr` el 7 de diciembre de 2026. La carpeta
`~/.config/hypr-dms-preview` conserva la preparación anterior como referencia.
No se ha iniciado Hyprland, cerrado Niri, ejecutado `dms setup` ni cambiado
servicios o ajustes compartidos de DMS.

Para probarla, guarda tu trabajo, cierra la sesión de Niri y selecciona
**Hyprland** en el selector de sesiones del inicio de sesión.
No inicies un segundo compositor desde una terminal de Niri.

DMS comparte `~/.config/dms` entre ambos escritorios. La instalación en disco
no ha cambiado ese directorio ni Niri; no se ha certificado el alcance de las
escrituras de temas y ajustes cuando DMS se ejecute en Hyprland.
Seleccionar otro archivo con `Hyprland -c` no aísla esas escrituras.

## Copia de seguridad y reversión

Respaldo:
`~/.local/state/hypr-dms-backups/20261207T200449.059319Z/`

Contiene la configuración antigua en `hypr/`, copias de `niri/` y `dms/`,
y los registros `manifest.json` y `evidence.txt` de la instalación.
La comprobación de hashes y conjuntos de archivos confirmó que Niri y DMS
quedaron intactos. El README y el comentario inicial se actualizaron después.

Para restaurar solamente el árbol Hyprland anterior, desde Niri o una TTY
y sin una sesión Hyprland abierta:

```sh
b="$HOME/.local/state/hypr-dms-backups/20261207T200449.059319Z"
if [ -d "$b/hypr" ] && [ -d "$HOME/.config/hypr" ] &&
   [ ! -e "$b/activated-hypr" ] && [ ! -L "$b/activated-hypr" ]; then
    mv -- "$HOME/.config/hypr" "$b/activated-hypr" &&
        mv -- "$b/hypr" "$HOME/.config/hypr"
fi
```

Esto conserva la nueva configuración en `activated-hypr/`. Atención:
la antigua configuración `.conf` no pasa el parser de Hyprland 0.57.2;
su restauración recupera los archivos históricos, no una sesión compatible.
Para volver a un escritorio conocido, selecciona Niri en el inicio de sesión.
