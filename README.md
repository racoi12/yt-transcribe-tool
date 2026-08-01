# yt-transcribe-tool

Transcribe entrevistas de YouTube (audio + subtítulos nativos + whisper) y corregilas a mano escuchando palabra por palabra.

## Requisitos
- `yt-dlp` y `whisper` (openai-whisper) instalados.

## Uso

```bash
./transcribe.sh "https://www.youtube.com/watch?v=XXXX" [modelo] [idioma]
```

Genera en `~/transcripciones/<fecha>/`:
- `audio.mp3`
- `audio.json` (whisper, con timestamps por palabra)
- `youtube_sub.es.srt` (subtítulos nativos de YouTube, si existen)

## Corrección

Abrí `index.html` en el navegador (doble click o `python3 -m http.server` en esta carpeta) y cargá:
1. `audio.mp3`
2. `audio.json`
3. (opcional) el texto de YouTube limpio, para comparar

Click en una palabra = la escuchás. Doble click = la editás. El cuadro "Corregido" es el texto final, editable, descargable como `.txt`.

Todo corre en el navegador, sin backend ni subida a ningún servidor.
