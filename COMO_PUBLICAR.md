# Sitio web de AGUS C.O.

**Dirección: https://agus-co.pages.dev** (Cloudflare Pages, gratis).
Copia de respaldo: https://gandulfo2195-hash.github.io/agus-co/

El sitio se publica solo: cada cambio que se guarda en el repositorio de GitHub
`gandulfo2195-hash/agus-co` (rama `main`) aparece en agus-co.pages.dev en uno o dos minutos.
Se puede hacer desde la computadora, el celular o una sesión de Claude Code en cualquier dispositivo.

```
AGUS-CO-sitio/
├─ index.html        la página
├─ proyectos.json    los proyectos y los datos de contacto (lo que vas a ir cambiando)
├─ img/              logo, ícono, imagen para compartir y portadas de los videos
├─ videos/           los 25 videos de CONTIGO, achicados para la web (16,5 MB)
└─ .nojekyll         archivo vacío que necesita la copia de GitHub Pages (no lo borres)
```

## Cómo agregar o editar proyectos

1. Abrí https://agus-co.pages.dev/#admin. Los visitantes no ven ese modo.
2. Usá **+ Agregar proyecto**, **Editar** o **Borrar**, y **Editar contacto** si cambia el correo o el WhatsApp. Los cambios quedan guardados en tu navegador mientras tanto.
3. Tocá **Descargar proyectos.json**.
4. En https://github.com/gandulfo2195-hash/agus-co tocá **Add file → Upload files**, subí ese `proyectos.json` (reemplaza al anterior) y tocá **Commit changes**. En uno o dos minutos el sitio se actualiza para todos.

Esto también funciona desde el celular, con el navegador o la app de GitHub.
Si a un proyecto le cargás una imagen, queda guardada dentro de `proyectos.json`, así que no hay que subir nada más.

## Agregar más videos de CONTIGO

1. Poné el video en `videos/` y su portada (una imagen vertical) en `img/`, con el mismo nombre: `CONTIGO_26_algo.mp4` y `CONTIGO_26_algo.jpg`.
2. En `index.html`, buscá la lista `VIDS` y agregá al final una línea como `["26_algo","Título del video",30]` (el último número son los segundos).
3. Subí los cambios a GitHub.

## Dirección propia (cuando compres el dominio, por ejemplo agusco.com.ar)

1. Registrá el dominio. Los `.com.ar` se registran en https://nic.ar con tu CUIT/CUIL.
2. En Cloudflare: **Workers & Pages → agus-co → Custom domains → Set up a custom domain**, escribí el dominio y seguí los pasos. Lo más simple es que el dominio use los DNS de Cloudflare (gratis).
3. Cambiá en `index.html` las dos líneas `og:url` y `og:image` para que usen la dirección nueva.

## Probarlo en tu computadora

Abrir `index.html` con doble clic funciona, pero en ese caso toma los proyectos guardados dentro de la página y no los de `proyectos.json`. Para verlo igual que en internet, en PowerShell:

```powershell
python -m http.server 8000 --directory "$HOME\Downloads\AGUS-CO-sitio"
```

y abrí http://localhost:8000
