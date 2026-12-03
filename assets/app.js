document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('[data-reveal]').forEach(el => {
    if ('IntersectionObserver' in window) {
      const observer = new IntersectionObserver(entries => entries.forEach(entry => { if (entry.isIntersecting) { entry.target.classList.add('is-visible'); observer.unobserve(entry.target); } }), {threshold:.12});
      observer.observe(el);
    } else el.classList.add('is-visible');
  });
  document.querySelectorAll('.letter-loader').forEach(el => {
    const word = el.dataset.word || el.textContent.trim(); el.textContent = '';
    [...word].forEach((letter, i) => { const span = document.createElement('span'); span.textContent = letter; span.style.animationDelay = `${i * 120}ms`; el.appendChild(span); });
  });
  const toggle = document.querySelector('[data-auth-toggle]');
  if (toggle) toggle.addEventListener('click', () => {
    const shell = document.querySelector('.auth-shell');
    shell.classList.toggle('show-register');
    const isRegister = shell.classList.contains('show-register');
    document.querySelector('#authHeading').textContent = isRegister ? 'Créer un compte' : 'Heureux de vous revoir';
    document.querySelector('#authSubheading').textContent = isRegister ? 'Rejoignez BourseLink et préparez votre avenir.' : 'Connectez-vous pour retrouver vos opportunités.';
  });
  const search = document.querySelector('#scholarshipSearch');
  if (search) search.addEventListener('input', () => document.querySelectorAll('[data-scholarship]').forEach(card => { card.hidden = !card.dataset.scholarship.toLowerCase().includes(search.value.toLowerCase()); }));
});
