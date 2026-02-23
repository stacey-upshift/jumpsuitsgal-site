/* layout.js — injects shared header + footer.
   Each page sets window.SITE_ROOT before loading this script.
   e.g. for a page 2 levels deep: window.SITE_ROOT = '../../'; */

(function () {
  const root = window.SITE_ROOT || '';
  const activePath = window.location.pathname;

  function navLink(href, label) {
    const full = root + href;
    const active = activePath.includes(href.replace('index.html','')) ? ' class="active"' : '';
    return `<a href="${full}"${active}>${label}</a>`;
  }

  const header = `
<div class="top-bar">
  <a href="${root}account/login.html">Log in</a>
  <span class="sep">or</span>
  <a href="${root}account/register.html">Create account</a>
  <span class="sep">|</span>
  <a href="${root}cart.html">Cart <span class="cart-count">0</span></a>
</div>
<header>
  <div class="header-inner">
    <a href="${root}index.html" class="logo">
      <img class="logo-img" src="${root}images/files/YaletownLife_200x.png" alt="Jumpsuits Gal | HALO Fitness"
           onerror="this.style.display='none';this.nextElementSibling.style.display='block'">
      <span style="display:none;font-family:'Playfair Display',serif;font-size:22px;font-weight:700;">Jumpsuits Gal</span>
      <span class="logo-sub">HALO Fitness</span>
    </a>
    <div class="header-right">
      <div class="search-bar">
        <input type="text" placeholder="Search…">
        <button>&#128269;</button>
      </div>
      <a href="${root}cart.html" class="cart-btn">Cart 0</a>
    </div>
  </div>
</header>
<nav>
  <div class="nav-inner">
    ${navLink('collections/anime/index.html',    'Anime Girl')}
    ${navLink('collections/shinjiru-anime-purple-maid/index.html', 'Shinjiru')}
    ${navLink('collections/summer/index.html',   'Summer Wear')}
    ${navLink('collections/sporty-yoga/index.html', 'Yoga Fitness')}
    ${navLink('collections/all/index.html',      'All')}
  </div>
</nav>`;

  const footer = `
<div class="newsletter">
  <h2>Subscribe to our newsletter</h2>
  <p>Promotions, new products and sales. Directly to your inbox.</p>
  <div class="newsletter-form">
    <input type="email" placeholder="Email">
    <button>Subscribe</button>
  </div>
</div>
<footer>
  <div class="footer-grid">
    <div class="footer-col">
      <h4>Follow Us</h4>
      <div class="social-links">
        <a href="https://www.facebook.com/Jumpsuitsgal/" target="_blank">Facebook</a>
        <a href="https://www.instagram.com/yaletown.girl/" target="_blank">Instagram</a>
      </div>
    </div>
    <div class="footer-col">
      <h4>Links</h4>
      <a href="${root}collections/anime/index.html">Anime Girl</a>
      <a href="${root}collections/shinjiru-anime-purple-maid/index.html">Shinjiru</a>
      <a href="${root}collections/summer/index.html">Summer Wear</a>
      <a href="${root}collections/sporty-yoga/index.html">Yoga Fitness</a>
      <a href="${root}collections/all/index.html">All</a>
    </div>
    <div class="footer-col">
      <h4>FAQ's</h4>
      <a href="${root}pages/shipping.html">Shipping</a>
      <a href="${root}pages/return-policy.html">Return Policy</a>
    </div>
    <div class="footer-col">
      <h4>Newsletter</h4>
      <p style="font-size:13px;color:#666;margin-bottom:10px;">Sign up for the latest news, offers and styles</p>
      <div class="footer-newsletter">
        <input type="email" placeholder="Email">
        <button>Subscribe</button>
      </div>
    </div>
  </div>
  <div class="footer-bottom">
    <span>Copyright &copy; 2026, <a href="${root}index.html">Jumpsuits for Women</a>. Powered by <a href="https://www.shopify.com" target="_blank">Shopify</a></span>
    <img src="${root}images/files/paypal_logo_rounded.png" alt="PayPal" onerror="this.style.display='none'">
  </div>
</footer>`;

  document.getElementById('site-header').innerHTML = header;
  document.getElementById('site-footer').innerHTML = footer;

  // Size button toggle
  document.addEventListener('click', function(e) {
    if (e.target.classList.contains('size-btn')) {
      e.target.closest('.size-btns').querySelectorAll('.size-btn').forEach(b => b.classList.remove('selected'));
      e.target.classList.add('selected');
    }
    if (e.target.classList.contains('filter-tag')) {
      e.target.classList.toggle('active');
    }
    if (e.target.dataset.qtyMinus !== undefined) {
      const inp = e.target.nextElementSibling;
      if (parseInt(inp.value) > 1) inp.value = parseInt(inp.value) - 1;
    }
    if (e.target.dataset.qtyPlus !== undefined) {
      const inp = e.target.previousElementSibling;
      inp.value = parseInt(inp.value) + 1;
    }
  });
})();
