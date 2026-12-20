# Tiko el Coquí

Cuento interactivo para niños, hecho en Godot. Tiko, un coquí travieso de El Yunque, se aleja de Mamá siguiendo a los cucubanos y el niño decide qué hace en cada momento. Cada final deja una enseñanza.

## Características

- **Historia ramificada**: 6 escenas y 3 finales distintos.
- **Narración en voz alta**: lee el texto y también las opciones con la síntesis de voz (TTS) del sistema, para los niños que todavía no leen. El botón **🔊 Escuchar** repite la narración.
- **Botones grandes** y texto en letra grande, pensados para manos y ojos pequeños.
- **Contenido en un JSON**: para cambiar o ampliar el cuento no hay que tocar código.

## Mapa de la historia

```mermaid
flowchart TD
    inicio -->|Quedarse con Mamá| cerca["cerca ⭐ Escuchar a Mamá nos mantiene seguros"]
    inicio -->|Seguir a los cucubanos| cucubanos
    cucubanos -->|¡Seguir saltando!| aguacero
    aguacero -->|Esconderse bajo una piedra| perdon["perdon ⭐ Pedir perdón lo arregla"]
    aguacero -->|Cantar fuerte: ¡CO-QUÍ!| canta["canta ⭐ Si te pierdes, pide ayuda"]
```

Al llegar a un final aparece el botón **Jugar otra vez**.

## Requisitos

- [Godot 4.7](https://godotengine.org/) (renderizador *Compatibility*).
- Para la narración: una voz en español instalada en el sistema operativo. Si no hay ninguna, el juego funciona igual pero sin voz y el botón **🔊 Escuchar** se oculta.

## Cómo ejecutarlo

1. Abre Godot y elige **Importar** → selecciona `project.godot`.
2. Pulsa **F5** (o el botón ▶).

Para generar un ejecutable usa **Proyecto → Exportar** y elige la plataforma.

## Publicar en la web

El juego está publicado en <https://tiko-coqui.pages.dev/> (Cloudflare Pages). Cada `push` a `main` lo vuelve a publicar automáticamente con GitHub Actions (`.github/workflows/deploy.yml`, necesita el secreto `CLOUDFLARE_API_TOKEN`). Para publicar a mano desde tu PC:

```bash
GODOT="ruta/a/Godot_v4.7.2-stable_win64_console.exe" ./publish.sh
```

El script exporta el preset **Web** a `exp/`, comprime `index.wasm` (Cloudflare Pages no acepta archivos de más de 25 MiB) y lo sube con `wrangler`. El `index.html` exportado lo descomprime en el navegador. Requiere Node.js y haber iniciado sesión con `npx wrangler login`.

## Estructura

| Archivo | Contenido |
|---|---|
| `project.godot` | Configuración del proyecto (ventana 1280×720, TTS activado). |
| `main.tscn` | Escena única: imagen de fondo, panel de texto, opciones y botón de escuchar. Incluye el tema visual. |
| `main.gd` | Carga `story.json`, muestra cada escena, crea los botones de opciones y narra. |
| `story.json` | El cuento: escenas, textos, opciones y enseñanzas. |
| `assets/` | Ilustraciones de cada escena (`<id>.png`). |

## Editar el cuento

`story.json` tiene una escena inicial (`start`) y un diccionario de escenas:

```json
{
  "start": "inicio",
  "scenes": {
    "inicio": {
      "image": "res://assets/inicio.png",
      "text": "Texto que se muestra y se narra.",
      "choices": [
        { "text": "Texto del botón", "next": "id_de_otra_escena" }
      ]
    },
    "final": {
      "image": "res://assets/final.png",
      "text": "Texto del final.",
      "lesson": "Enseñanza que aparece con ⭐."
    }
  }
}
```

- `choices`: opciones del niño. Si se omite, la escena es un final.
- `lesson`: opcional, se muestra debajo del texto con una ⭐.
- Cada `next` debe ser el id de una escena existente.
- Para una escena nueva, agrega su imagen en `assets/` (formato 16:9 recomendado).
