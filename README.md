# La Trinchera — Archivo

Archivo permanente y versionado del blog **desdetutrinchera.com** (activo ~2017–2022),
rescatado desde la [Wayback Machine](https://web.archive.org/) tras la pérdida del hosting original.

El objetivo de este repositorio es **que el contenido nunca vuelva a perderse**: aquí queda
guardado en Git, y desde aquí puede volver a publicarse en WordPress.com u otra plataforma.

## Estructura

```
latrinchera/
├── posts/           ← cada artículo rescatado (Markdown o HTML)
├── imagenes/        ← medios recuperados (fotos, portadas)
├── rescate/         ← material crudo tal como salió de la Wayback Machine
│   ├── html/        ← HTML original de cada captura
│   └── feed_rss.xml ← feed archivado (importable directo a WordPress)
├── herramientas/
│   └── rescatar_trinchera.sh   ← script de descarga desde archive.org
└── COMO_RESCATAR.md ← guía paso a paso
```

## Estado del rescate

| Fase | Estado |
|------|--------|
| 1. Verificar contenido en la Wayback Machine | ⬜ pendiente |
| 2. Descarga masiva (`rescatar_trinchera.sh`) | ⬜ pendiente |
| 3. Subir material crudo a `rescate/` | ⬜ pendiente |
| 4. Limpieza y conversión a `posts/` | ⬜ pendiente |
| 5. Republicación en WordPress.com | ⬜ pendiente |

> **Nota:** los pasos 1–3 se ejecutan desde una máquina con acceso a internet
> (el entorno de Claude tiene bloqueado archive.org). Los pasos 4–5 los hace Claude.
