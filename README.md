# Accesorios Gaming — xtralife (portfolio estático)

Adaptación estática del HTML renderizado de la landing de accesorios de xtralife para publicarla como proyecto de portfolio en GitHub Pages.

## Preparación

1. Ejecuta `preparar-proyecto.bat` para descargar y ordenar los 63 recursos visuales detectados en la captura.
2. Ejecuta `probar-local.bat` para abrirla en `http://localhost:8000`.
3. Sube el contenido de esta carpeta a la raíz del repositorio.
4. Activa GitHub Pages desde `main` y `/(root)`.

## Alcance

La descarga original era el HTML renderizado de una aplicación Angular. Esta versión conserva la presentación estática y los enlaces, pero no reproduce funciones de servidor como cuenta, carrito, buscador, compra, stock en tiempo real o analítica.

## Estructura

- `index.html`: estructura renderizada limpia.
- `css/components.css`: estilos de componentes extraídos.
- `css/portfolio.css`: correcciones para la versión estática.
- `js/main.js`: fallback de recursos y desplazamiento básico de carruseles.
- `assets/`: imágenes e iconos organizados.
