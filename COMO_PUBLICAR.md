# Sitio web de AGUS C.O.: cómo publicarlo

Esta carpeta es el sitio completo y listo para subir. No necesita servidor ni base de datos.

```
AGUS-CO-sitio/
├─ index.html        la página
├─ proyectos.json    los proyectos y los datos de contacto (lo que vas a ir cambiando)
├─ img/              logo, ícono, imagen para compartir y portadas de los videos
├─ videos/           los 25 videos de CONTIGO, achicados para la web (16,5 MB)
└─ .nojekyll         archivo vacío que necesita GitHub Pages (no lo borres)
```

## Opción recomendada: GitHub Pages (gratis)

1. Entrá a https://github.com/new y creá un repositorio **público** llamado `agus-co` (o el nombre que quieras).
2. En el repositorio nuevo tocá **«uploading an existing file»** y arrastrá **todo el contenido** de esta carpeta (los archivos y las carpetas `img` y `videos`, no la carpeta `AGUS-CO-sitio` entera). Tocá **Commit changes**.
   - El archivo `.nojekyll` está oculto en Windows. Si no aparece al arrastrar, creálo después en GitHub con **Add file → Create new file**, nombre `.nojekyll` y sin contenido.
3. Andá a **Settings → Pages**. En «Branch» elegí `main` y la carpeta `/ (root)`, y tocá **Save**.
4. En uno o dos minutos el sitio queda en `https://TU-USUARIO.github.io/agus-co/`.

> **Dirección principal hoy: https://agus-co.pages.dev** (Cloudflare Pages, gratis). Después de cambiar algo (por ejemplo `proyectos.json`), ejecutá `publicar.ps1` de esta carpeta para actualizarla. La copia de GitHub Pages sigue funcionando como respaldo.

## Dirección propia (por ejemplo agusco.com.ar)

1. Registrá el dominio. Los `.com.ar` se registran en https://nic.ar con tu CUIT/CUIL; los `.com` en cualquier registrador.
2. En la zona DNS del dominio (en NIC Argentina tenés que delegarla a un proveedor de DNS, por ejemplo Cloudflare, que es gratis) cargá:
   - 4 registros **A** para el dominio raíz (`@`): `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   - 1 registro **CNAME** para `www` que apunte a `TU-USUARIO.github.io`
3. En GitHub, **Settings → Pages → Custom domain**, escribí `agusco.com.ar` y guardá. Cuando aparezca, tildá **Enforce HTTPS**.
4. Los cambios de DNS pueden tardar desde minutos hasta 24 horas.

## Cómo agregar o editar proyectos

1. Abrí tu sitio agregando `#admin` al final de la dirección, por ejemplo `https://agusco.com.ar/#admin`. Los visitantes no ven ese modo.
2. Usá **+ Agregar proyecto**, **Editar** o **Borrar**, y **Editar contacto** si cambia el correo o el WhatsApp. Los cambios quedan guardados en tu navegador mientras tanto.
3. Tocá **Descargar proyectos.json**.
4. En GitHub abrí el repositorio, tocá **Add file → Upload files**, subí ese `proyectos.json` (reemplaza al anterior) y tocá **Commit changes**. En un minuto el sitio se actualiza para todos.

Si a un proyecto le cargás una imagen, queda guardada dentro de `proyectos.json`, así que no hay que subir nada más.

## Agregar más videos de CONTIGO

1. Poné el video en `videos/` y su portada (una imagen vertical) en `img/`, con el mismo nombre: `CONTIGO_26_algo.mp4` y `CONTIGO_26_algo.jpg`.
2. En `index.html`, buscá la lista `VIDS` y agregá al final una línea como `["26_algo","Título del video",30]` (el último número son los segundos).

## Probarlo en tu computadora

Abrir `index.html` con doble clic funciona, pero en ese caso toma los proyectos guardados dentro de la página y no los de `proyectos.json`. Para verlo igual que en internet, en PowerShell:

```powershell
python -m http.server 8000 --directory "$HOME\Downloads\AGUS-CO-sitio"
```

y abrí http://localhost:8000
