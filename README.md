# Cockpit · Rockstar-Effie 2026

Cockpit estático para el proyecto **Rockstar-Effie** (Springtime). Publicado en
**GitHub Pages**, separado del cockpit de Gatorade (que vive en Cloudflare Pages).

- **URL pública:** https://juanmalinares.github.io/rockstar-effie-cockpit/
- **Repo:** https://github.com/juanmalinares/rockstar-effie-cockpit

## Flujo: fuente → HTML → Pages

A diferencia del cockpit de Gatorade (markdown → `build.js` → HTML), este cockpit
hoy se mantiene como **un único HTML autocontenido** (sin build). La fuente de
verdad vive en el vault:

```
AI OS/Vault/20-Work/JML/Springtime/Rockstar-Effie/Rockstar-Effie_cockpit.html
```

El artefacto publicado es ese mismo archivo copiado a `index.html` en este repo.

### Regenerar / actualizar (en cada cierre de sesión)

1. Editá la fuente en el vault:
   `Rockstar-Effie/Rockstar-Effie_cockpit.html`
2. Copiá la fuente sobre el artefacto publicable y publicá:

   ```bash
   bash publish.sh
   ```

   El script copia la fuente del vault a `index.html`, hace commit y `git push`.
   GitHub Pages republica solo desde la rama `main`.

> Si en el futuro se adopta una fuente en markdown (como Gatorade), se agrega un
> `build.js` que genere `index.html`, y `publish.sh` pasa a llamarlo antes del push.

## Notas

- El HTML solo depende de Google Fonts (CDN); no hay otro build ni dependencias.
- Repo **público** (requisito de GitHub Pages gratuito y de la URL pública).
- No mezclar con el cockpit de Gatorade: son repos y hostings distintos.
