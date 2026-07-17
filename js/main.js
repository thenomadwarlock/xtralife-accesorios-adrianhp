document.addEventListener('DOMContentLoaded', () => {
  // Si un asset local aún no se ha descargado, carga su copia pública original.
  document.querySelectorAll('[data-remote-src]').forEach((element) => {
    element.addEventListener('error', () => {
      const fallback = element.dataset.remoteSrc;
      if (fallback && element.getAttribute('src') !== fallback) {
        element.setAttribute('src', fallback);
      }
    }, { once: true });
  });

  // Mejora básica para las flechas de los carruseles de la captura estática.
  document.querySelectorAll('.leftArrow, .rightArrow, .left-big-arrow, .right-big-arrow').forEach((button) => {
    button.addEventListener('click', (event) => {
      event.preventDefault();
      const scope = button.closest('module-slider, carousel, .module-slider, .carouselWrapper') || button.parentElement;
      const scroller = scope?.querySelector('.contextuables-scroll, .module-slider, carousel, .carouselWrapper') || scope;
      if (!scroller) return;
      const direction = button.className.toString().toLowerCase().includes('left') ? -1 : 1;
      scroller.scrollBy({ left: direction * Math.max(320, scroller.clientWidth * 0.8), behavior: 'smooth' });
    });
  });

  const note = document.createElement('div');
  note.className = 'portfolio-static-note';
  note.innerHTML = 'Versión estática de portfolio: navegación y compra se abren en xtralife.<button aria-label="Cerrar">×</button>';
  note.querySelector('button').addEventListener('click', () => note.remove());
  document.body.appendChild(note);
});
