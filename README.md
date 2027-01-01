# Tools

Complementos y herramientas para crear en Roblox Studio, Godot 4 y Blender. [Descargar el kit ZIP](https://github.com/NexoLord16/Tools/archive/refs/heads/main.zip).

El ZIP contiene el filtro CCTV y la configuración de Rokit. Los demás complementos se obtienen directamente de sus autores. Cada uno conserva su licencia y sus condiciones de acceso.

## Roblox Studio

Para trabajar solo en Studio, abre la ficha del complemento que necesitas con tu cuenta de Roblox e instálalo si está disponible. Comprueba el resultado en la pestaña Plugins de Studio.

| Complemento | Para qué sirve |
| --- | --- |
| [Archimedes](https://create.roblox.com/store/asset/144938633) | Construir arcos y curvas con piezas |
| [Building Tools](https://create.roblox.com/store/asset/144950355) | Mover, rotar y redimensionar piezas |
| [TerrainSaverPlugin](https://create.roblox.com/store/asset/148042198) | Guardar terreno |
| [GapFill V2.0](https://create.roblox.com/store/asset/165687726) | Rellenar huecos entre piezas |
| [Studio Build Suite](https://create.roblox.com/store/asset/260276858) | Alinear y ajustar piezas |
| [Road Builder · Scripter_Rickster / SR Studios](https://github.com/ScripterRickster/Road-Builder) | Trazar carreteras, cruces y vías |
| [Rojo](https://github.com/rojo-rbx/rojo) | Sincronizar archivos locales con Studio |

### Programar con Luau

Instala [Rokit](https://github.com/rojo-rbx/rokit), descomprime el ZIP y abre una terminal en la carpeta que contiene este README. Revisa [las versiones](roblox/rokit.toml) y ejecuta estos comandos con Studio cerrado.

```sh
cd roblox
rokit install
rojo --version
rojo plugin install
```

Abre Studio y busca Rojo en Plugins. Para usar las herramientas desde tu propio proyecto, copia allí el archivo `rokit.toml` y ejecuta `rokit install`. Si ya tienes uno, combina las entradas para conservar tu configuración.

Además de Rojo, el archivo incluye Wally para paquetes, Lune para ejecutar scripts, StyLua para dar formato, Selene para detectar errores y Luau LSP para el editor. Las versiones corresponden al entorno de desarrollo original. Si una descarga falla, comprueba los lanzamientos del autor para tu plataforma.

## Godot 4 · Filtro CCTV

1. Copia [cctv_filter](godot/addons/cctv_filter) dentro de la carpeta `addons` de tu proyecto. El shader debe quedar en `res://addons/cctv_filter/cctv.gdshader`.
2. Arrastra `cctv_filter.tscn` al árbol de la escena. Para aplicar el efecto solo a una cámara, colócalo dentro de su SubViewport.
3. Ejecuta la escena y alterna la visibilidad de CCTVFilter para comparar. Ajusta la distorsión en el material de Screen.

Conserva la [licencia MIT](godot/addons/cctv_filter/LICENSE) al compartir el filtro.

## Blender y utilidades

- [MCP for Blender · Siddharth Ahuja](https://github.com/ahujasid/blender-mcp) conecta Blender a un cliente MCP. Sigue la guía del autor para instalar el complemento y el servidor compatibles. Conecta solo clientes de confianza.
- [uv y uvx](https://github.com/astral-sh/uv) permiten gestionar herramientas de Python y ejecutar el servidor.
- [Git](https://git-scm.com/) permite versionar tus propios proyectos.
