<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>NexusShop — Dark Edition</title>
  <link href="https://fonts.googleapis.com/css2?family=Syne:wght@600;700;800&family=DM+Sans:wght@300;400;500;600&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
  <style>
    :root {
      --void: #080C14;
      --surface: #0F1624;
      --surface-2: #16202F;
      --surface-3: #1C2A3D;
      --border: #1E2D42;
      --border-2: #2A3D58;
      --lime: #C8F03E;
      --lime-dim: #8AAA1A;
      --lime-glow: rgba(200,240,62,0.12);
      --text: #E8EDF5;
      --text-2: #A8B8D0;
      --muted: #5A6E8A;
      --danger: #FF4757;
      --gold: #F0C040;
      --radius: 4px;
      --radius-lg: 8px;
    }

    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    html { scroll-behavior: smooth; }
    body {
      font-family: 'DM Sans', system-ui, sans-serif;
      background: var(--void);
      color: var(--text);
      -webkit-font-smoothing: antialiased;
      min-height: 100vh;
      overflow-x: hidden;
    }

    h1,h2,h3,h4,h5,.brand-name { font-family: 'Syne', sans-serif; }
    .mono { font-family: 'JetBrains Mono', monospace; }
    a { color: inherit; text-decoration: none; }
    img { display: block; }
    button { font-family: 'DM Sans', sans-serif; cursor: pointer; }

    .container { width: 100%; max-width: 1240px; margin: 0 auto; padding: 0 28px; }

    /* ===== SCAN LINE overlay ===== */
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      background: repeating-linear-gradient(
        0deg,
        transparent,
        transparent 2px,
        rgba(0,0,0,0.04) 2px,
        rgba(0,0,0,0.04) 4px
      );
      pointer-events: none;
      z-index: 999;
    }

    /* ===== HEADER ===== */
    header {
      position: sticky;
      top: 0;
      z-index: 100;
      background: rgba(8,12,20,0.9);
      backdrop-filter: blur(16px);
      border-bottom: 1px solid var(--border);
    }

    .top-bar {
      background: var(--lime);
      color: var(--void);
      font-family: 'JetBrains Mono', monospace;
      font-size: 11px;
      font-weight: 600;
      text-align: center;
      padding: 6px 0;
      letter-spacing: 0.1em;
      text-transform: uppercase;
      overflow: hidden;
    }

    .ticker-text {
      display: inline-block;
      white-space: nowrap;
      animation: ticker 22s linear infinite;
    }
    @keyframes ticker {
      from { transform: translateX(100vw); }
      to { transform: translateX(-100%); }
    }

    .header-inner {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 20px;
      padding: 16px 0;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 10px;
      font-family: 'Syne', sans-serif;
      font-weight: 800;
      font-size: 22px;
      letter-spacing: -0.02em;
      color: var(--text);
    }

    .brand-icon {
      width: 32px; height: 32px;
      background: var(--lime);
      clip-path: polygon(0 0, 80% 0, 100% 50%, 80% 100%, 0 100%);
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }
    .brand-icon::after {
      content: "N";
      font-family: 'Syne', sans-serif;
      font-size: 14px;
      font-weight: 800;
      color: var(--void);
      margin-right: 4px;
    }

    .brand .accent { color: var(--lime); }

    nav.main-nav ul {
      display: flex;
      gap: 2px;
      list-style: none;
      align-items: center;
    }

    nav.main-nav li a {
      display: flex;
      align-items: center;
      gap: 7px;
      padding: 8px 14px;
      border-radius: var(--radius);
      color: var(--text-2);
      font-size: 14px;
      font-weight: 500;
      letter-spacing: 0.01em;
      transition: color .15s, background .15s;
    }
    nav.main-nav li a:hover {
      color: var(--lime);
      background: var(--lime-glow);
    }
    nav.main-nav li a i { font-size: 13px; opacity: 0.7; }

    .search-bar {
      display: flex;
      align-items: center;
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 0 4px 0 14px;
      min-width: 240px;
      transition: border-color .15s;
    }
    .search-bar:focus-within { border-color: var(--lime); }

    .search-bar input {
      background: transparent;
      border: 0;
      outline: 0;
      color: var(--text);
      font-size: 13.5px;
      font-family: 'DM Sans', sans-serif;
      width: 100%;
      padding: 9px 0;
    }
    .search-bar input::placeholder { color: var(--muted); }

    .search-bar button {
      background: var(--lime);
      border: 0;
      width: 30px; height: 30px;
      border-radius: 2px;
      display: grid;
      place-items: center;
      color: var(--void);
      font-size: 12px;
      transition: background .15s;
      flex-shrink: 0;
    }
    .search-bar button:hover { background: #d8ff60; }

    .hdr-actions { display: flex; align-items: center; gap: 6px; }

    .icon-btn {
      background: transparent;
      border: 1px solid var(--border);
      color: var(--text-2);
      width: 38px; height: 38px;
      border-radius: var(--radius);
      display: grid;
      place-items: center;
      font-size: 15px;
      transition: border-color .15s, color .15s;
      cursor: pointer;
      position: relative;
    }
    .icon-btn:hover { border-color: var(--lime); color: var(--lime); }

    .cart-badge {
      position: absolute;
      top: -5px; right: -5px;
      background: var(--lime);
      color: var(--void);
      font-family: 'JetBrains Mono', monospace;
      font-size: 10px;
      font-weight: 600;
      width: 18px; height: 18px;
      border-radius: 50%;
      display: grid;
      place-items: center;
    }

    .mobile-toggle {
      display: none;
      background: transparent;
      border: 1px solid var(--border);
      color: var(--text);
      width: 38px; height: 38px;
      border-radius: var(--radius);
      place-items: center;
      font-size: 16px;
    }

    /* ===== HERO ===== */
    .hero {
      padding: 72px 0 60px;
      position: relative;
      overflow: hidden;
    }

    .hero::before {
      content: "";
      position: absolute;
      top: -120px; right: -120px;
      width: 600px; height: 600px;
      border-radius: 50%;
      background: radial-gradient(circle, rgba(200,240,62,0.07) 0%, transparent 65%);
      pointer-events: none;
    }

    .hero-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 56px;
      align-items: center;
    }

    .hero-label {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: 'JetBrains Mono', monospace;
      font-size: 11px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 0.14em;
      color: var(--lime);
      margin-bottom: 20px;
    }
    .hero-label::before {
      content: "";
      width: 24px; height: 1px;
      background: var(--lime);
    }

    .hero h1 {
      font-size: 52px;
      font-weight: 800;
      line-height: 1.0;
      letter-spacing: -0.03em;
      margin-bottom: 20px;
      color: var(--text);
    }
    .hero h1 .hl {
      color: var(--lime);
      display: inline;
    }

    .hero-desc {
      color: var(--text-2);
      font-size: 16px;
      line-height: 1.65;
      margin-bottom: 36px;
      max-width: 440px;
      font-weight: 300;
    }

    .hero-btns { display: flex; gap: 12px; flex-wrap: wrap; }

    .btn {
      display: inline-flex;
      align-items: center;
      gap: 9px;
      padding: 13px 24px;
      border-radius: var(--radius);
      font-size: 14.5px;
      font-weight: 600;
      letter-spacing: 0.01em;
      transition: transform .15s, box-shadow .15s, background .15s;
      border: 0;
    }
    .btn:hover { transform: translateY(-2px); }

    .btn-lime {
      background: var(--lime);
      color: var(--void);
    }
    .btn-lime:hover { background: #d8ff60; box-shadow: 0 8px 32px rgba(200,240,62,0.28); }

    .btn-outline {
      background: transparent;
      border: 1px solid var(--border-2);
      color: var(--text);
    }
    .btn-outline:hover { border-color: var(--lime); color: var(--lime); }

    /* Hero stat strip */
    .hero-stats {
      display: flex;
      gap: 28px;
      margin-top: 44px;
      padding-top: 28px;
      border-top: 1px solid var(--border);
    }
    .stat-item { display: flex; flex-direction: column; gap: 3px; }
    .stat-item .num {
      font-family: 'Syne', sans-serif;
      font-size: 22px;
      font-weight: 800;
      color: var(--text);
    }
    .stat-item .label {
      font-size: 12px;
      color: var(--muted);
      text-transform: uppercase;
      letter-spacing: 0.07em;
      font-family: 'JetBrains Mono', monospace;
    }

    /* Hero visual */
    .hero-visual {
      position: relative;
    }

    .hero-img-frame {
      position: relative;
      border-radius: var(--radius-lg);
      overflow: hidden;
      aspect-ratio: 4/4.5;
      border: 1px solid var(--border);
    }
    .hero-img-frame img {
      width: 100%; height: 100%;
      object-fit: cover;
      filter: brightness(0.85) saturate(0.9);
      transition: transform 6s ease;
    }
    .hero-img-frame:hover img { transform: scale(1.03); }

    /* Overlay gradient */
    .hero-img-frame::after {
      content: "";
      position: absolute;
      inset: 0;
      background: linear-gradient(to top, rgba(8,12,20,0.55) 0%, transparent 50%);
    }

    /* Floating tag */
    .float-tag {
      position: absolute;
      background: var(--surface);
      border: 1px solid var(--border-2);
      border-radius: var(--radius-lg);
      padding: 14px 18px;
      z-index: 5;
      backdrop-filter: blur(8px);
    }
    .float-tag.tl {
      top: 22px; left: -20px;
      border-left: 3px solid var(--lime);
    }
    .float-tag.br {
      bottom: 22px; right: -20px;
      border-left: 3px solid var(--gold);
    }
    .float-tag .ft-label {
      font-family: 'JetBrains Mono', monospace;
      font-size: 10px;
      text-transform: uppercase;
      letter-spacing: 0.1em;
      color: var(--muted);
      margin-bottom: 3px;
    }
    .float-tag .ft-val {
      font-family: 'Syne', sans-serif;
      font-size: 15px;
      font-weight: 700;
      color: var(--text);
    }
    .float-tag .ft-val.lime { color: var(--lime); }
    .float-tag .ft-val.gold { color: var(--gold); }

    /* ===== SECTION BASE ===== */
    .section { padding: 72px 0; }

    .sec-eyebrow {
      font-family: 'JetBrains Mono', monospace;
      font-size: 11px;
      text-transform: uppercase;
      letter-spacing: 0.14em;
      color: var(--lime);
      margin-bottom: 8px;
    }
    .sec-head {
      display: flex;
      align-items: flex-end;
      justify-content: space-between;
      gap: 20px;
      margin-bottom: 36px;
      flex-wrap: wrap;
      border-bottom: 1px solid var(--border);
      padding-bottom: 20px;
    }
    .sec-head h2 {
      font-size: 30px;
      font-weight: 800;
      letter-spacing: -0.02em;
      color: var(--text);
      line-height: 1.1;
    }
    .sec-head .sub {
      color: var(--muted);
      font-size: 13.5px;
      max-width: 380px;
      line-height: 1.6;
    }

    /* ===== CATEGORIES ===== */
    .cat-grid {
      display: grid;
      grid-template-columns: repeat(6, 1fr);
      gap: 10px;
    }

    .cat-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 18px 14px;
      cursor: pointer;
      transition: border-color .2s, background .2s, transform .2s;
      position: relative;
      overflow: hidden;
    }
    .cat-card::before {
      content: "";
      position: absolute;
      bottom: 0; left: 0; right: 0;
      height: 2px;
      background: var(--lime);
      transform: scaleX(0);
      transform-origin: left;
      transition: transform .25s ease;
    }
    .cat-card:hover {
      border-color: var(--border-2);
      background: var(--surface-2);
      transform: translateY(-3px);
    }
    .cat-card:hover::before { transform: scaleX(1); }

    .cat-card .ci {
      width: 38px; height: 38px;
      background: var(--lime-glow);
      border: 1px solid rgba(200,240,62,0.2);
      border-radius: var(--radius);
      display: grid;
      place-items: center;
      margin-bottom: 12px;
      color: var(--lime);
      font-size: 16px;
    }
    .cat-card h4 {
      font-size: 13.5px;
      font-weight: 600;
      color: var(--text);
      margin-bottom: 3px;
    }
    .cat-card .cnt {
      font-family: 'JetBrains Mono', monospace;
      font-size: 11px;
      color: var(--muted);
    }

    /* ===== PRODUCTS ===== */
    .prod-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 12px;
    }

    .product {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius-lg);
      overflow: hidden;
      position: relative;
      display: flex;
      flex-direction: column;
      transition: border-color .2s, transform .2s, box-shadow .2s;
      cursor: pointer;
    }
    .product:hover {
      border-color: var(--border-2);
      transform: translateY(-4px);
      box-shadow: 0 20px 48px rgba(0,0,0,0.5);
    }

    .product .media {
      position: relative;
      overflow: hidden;
      aspect-ratio: 4/3;
    }
    .product .media img {
      width: 100%; height: 100%;
      object-fit: cover;
      filter: brightness(0.9) saturate(0.85);
      transition: transform .4s ease, filter .4s ease;
    }
    .product:hover .media img {
      transform: scale(1.06);
      filter: brightness(0.95) saturate(1);
    }

    /* SIGNATURE: Ticker bar on hover */
    .product .ticker-bar {
      position: absolute;
      bottom: 0; left: 0; right: 0;
      background: var(--lime);
      color: var(--void);
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 10px 14px;
      transform: translateY(100%);
      transition: transform .25s ease;
      z-index: 3;
      gap: 8px;
    }
    .product:hover .ticker-bar { transform: translateY(0); }
    .product .ticker-bar .tb-price {
      font-family: 'JetBrains Mono', monospace;
      font-weight: 600;
      font-size: 14px;
    }
    .product .ticker-bar .tb-btn {
      background: var(--void);
      color: var(--lime);
      border: 0;
      padding: 6px 12px;
      border-radius: var(--radius);
      font-size: 12px;
      font-weight: 700;
      font-family: 'DM Sans', sans-serif;
      white-space: nowrap;
      transition: background .15s;
    }
    .product .ticker-bar .tb-btn:hover { background: #0d1620; }

    .prod-badge {
      position: absolute;
      top: 12px; left: 12px;
      font-family: 'JetBrains Mono', monospace;
      font-size: 11px;
      font-weight: 600;
      padding: 4px 9px;
      border-radius: 2px;
      z-index: 2;
    }
    .prod-badge.new-badge { background: var(--lime); color: var(--void); }
    .prod-badge.sale-badge { background: var(--danger); color: #fff; }

    .prod-wish {
      position: absolute;
      top: 12px; right: 12px;
      background: rgba(8,12,20,0.7);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      width: 32px; height: 32px;
      display: grid;
      place-items: center;
      color: var(--text-2);
      font-size: 13px;
      z-index: 2;
      transition: border-color .15s, color .15s;
      cursor: pointer;
    }
    .prod-wish:hover { border-color: var(--danger); color: var(--danger); }

    .prod-body {
      padding: 14px 16px 16px;
      flex: 1;
      display: flex;
      flex-direction: column;
      gap: 8px;
    }

    .prod-cat {
      font-family: 'JetBrains Mono', monospace;
      font-size: 10px;
      text-transform: uppercase;
      letter-spacing: 0.1em;
      color: var(--lime);
    }

    .product h5 {
      font-size: 14.5px;
      font-weight: 700;
      color: var(--text);
      line-height: 1.3;
    }

    .prod-meta {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      margin-top: auto;
    }

    .prod-price {
      display: flex;
      flex-direction: column;
      gap: 1px;
    }
    .prod-price .cur {
      font-family: 'JetBrains Mono', monospace;
      font-size: 15px;
      font-weight: 600;
      color: var(--text);
    }
    .prod-price .old {
      font-family: 'JetBrains Mono', monospace;
      font-size: 11.5px;
      color: var(--muted);
      text-decoration: line-through;
    }

    .stars { color: var(--gold); font-size: 11px; letter-spacing: 1px; }

    /* ===== DEAL ===== */
    .deal-block {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius-lg);
      overflow: hidden;
      display: grid;
      grid-template-columns: 0.95fr 1.05fr;
    }

    .deal-img-wrap {
      position: relative;
      overflow: hidden;
    }
    .deal-img-wrap img {
      width: 100%; height: 100%;
      object-fit: cover;
      filter: brightness(0.8) saturate(0.8);
      display: block;
    }
    .deal-img-wrap::after {
      content: "";
      position: absolute;
      inset: 0;
      background: linear-gradient(to right, transparent 60%, var(--surface) 100%);
    }

    .deal-content {
      padding: 44px 40px;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }

    .deal-content h3 {
      font-size: 30px;
      font-weight: 800;
      letter-spacing: -0.02em;
      color: var(--text);
      margin: 8px 0 6px;
    }
    .deal-content .sub { color: var(--text-2); font-size: 14.5px; margin-bottom: 28px; }

    /* Timer */
    .deal-timer {
      display: flex;
      gap: 8px;
      margin-bottom: 28px;
    }
    .time-block {
      background: var(--void);
      border: 1px solid var(--border-2);
      border-radius: var(--radius);
      padding: 14px 16px;
      text-align: center;
      min-width: 66px;
    }
    .time-block .t-num {
      font-family: 'JetBrains Mono', monospace;
      font-size: 22px;
      font-weight: 600;
      color: var(--lime);
      line-height: 1;
    }
    .time-block .t-label {
      font-size: 10px;
      font-family: 'JetBrains Mono', monospace;
      text-transform: uppercase;
      letter-spacing: 0.1em;
      color: var(--muted);
      margin-top: 4px;
    }

    .deal-price-row {
      display: flex;
      align-items: center;
      gap: 14px;
      margin-bottom: 10px;
    }
    .deal-price-row .big-price {
      font-family: 'Syne', sans-serif;
      font-size: 36px;
      font-weight: 800;
      color: var(--text);
    }
    .deal-price-row .old-price {
      font-family: 'JetBrains Mono', monospace;
      font-size: 15px;
      color: var(--muted);
      text-decoration: line-through;
    }
    .deal-badge {
      background: var(--lime);
      color: var(--void);
      font-family: 'JetBrains Mono', monospace;
      font-size: 12px;
      font-weight: 600;
      padding: 5px 11px;
      border-radius: 2px;
    }

    .stock-bar { margin-bottom: 24px; }
    .stock-label {
      font-family: 'JetBrains Mono', monospace;
      font-size: 11px;
      color: var(--muted);
      text-transform: uppercase;
      letter-spacing: 0.07em;
      margin-bottom: 6px;
    }
    .stock-label span { color: var(--gold); }
    .stock-track {
      height: 4px;
      background: var(--border);
      border-radius: 2px;
      overflow: hidden;
    }
    .stock-fill {
      height: 100%;
      width: 22%;
      background: var(--gold);
      border-radius: 2px;
    }

    /* ===== TESTIMONIALS ===== */
    .testi-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 14px;
    }
    .testi-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius-lg);
      padding: 22px;
      display: flex;
      flex-direction: column;
      gap: 14px;
      transition: border-color .2s;
    }
    .testi-card:hover { border-color: var(--border-2); }

    .testi-card .quote {
      color: var(--text-2);
      font-size: 14px;
      line-height: 1.7;
      font-weight: 300;
      flex: 1;
    }
    .testi-card .quote::before { content: '"'; color: var(--lime); font-family: 'Syne', sans-serif; font-size: 28px; line-height: 0; vertical-align: -10px; margin-right: 3px; }

    .testi-author {
      display: flex;
      align-items: center;
      gap: 10px;
      border-top: 1px solid var(--border);
      padding-top: 14px;
    }
    .testi-author img {
      width: 38px; height: 38px;
      border-radius: 50%;
      object-fit: cover;
      border: 1px solid var(--border-2);
    }
    .testi-author .name { font-size: 14px; font-weight: 600; color: var(--text); }
    .testi-author .verified {
      font-family: 'JetBrains Mono', monospace;
      font-size: 10px;
      color: var(--muted);
      text-transform: uppercase;
      letter-spacing: 0.07em;
    }
    .stars-sm { color: var(--gold); font-size: 12px; }

    /* ===== NEWSLETTER ===== */
    .newsletter {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius-lg);
      padding: 52px 48px;
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 48px;
      align-items: center;
      position: relative;
      overflow: hidden;
    }
    .newsletter::before {
      content: "";
      position: absolute;
      top: -80px; right: -80px;
      width: 280px; height: 280px;
      border-radius: 50%;
      background: radial-gradient(circle, rgba(200,240,62,0.08) 0%, transparent 65%);
    }
    .newsletter h3 {
      font-size: 26px;
      font-weight: 800;
      letter-spacing: -0.02em;
      color: var(--text);
      margin: 8px 0 10px;
    }
    .newsletter .nl-sub { color: var(--text-2); font-size: 14px; line-height: 1.65; font-weight: 300; }

    .nl-form {
      display: flex;
      flex-direction: column;
      gap: 10px;
    }
    .nl-form input {
      background: var(--void);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 13px 16px;
      color: var(--text);
      font-size: 14px;
      font-family: 'DM Sans', sans-serif;
      outline: none;
      transition: border-color .15s;
    }
    .nl-form input::placeholder { color: var(--muted); }
    .nl-form input:focus { border-color: var(--lime); }
    .nl-msg {
      font-family: 'JetBrains Mono', monospace;
      font-size: 12px;
      color: var(--lime);
      display: none;
    }

    /* ===== FOOTER ===== */
    footer {
      margin-top: 0;
      padding: 48px 0 28px;
      border-top: 1px solid var(--border);
    }
    .footer-inner {
      display: flex;
      gap: 48px;
      justify-content: space-between;
      flex-wrap: wrap;
      margin-bottom: 40px;
    }
    .footer-brand { max-width: 300px; }
    .footer-brand .desc {
      color: var(--muted);
      font-size: 13.5px;
      line-height: 1.65;
      margin-top: 12px;
      font-weight: 300;
    }
    .footer-socials { display: flex; gap: 8px; margin-top: 16px; }

    .footer-col h5 {
      font-size: 12px;
      font-family: 'JetBrains Mono', monospace;
      text-transform: uppercase;
      letter-spacing: 0.1em;
      color: var(--muted);
      margin-bottom: 14px;
    }
    .footer-col a {
      display: block;
      font-size: 14px;
      color: var(--text-2);
      padding: 4px 0;
      transition: color .15s;
    }
    .footer-col a:hover { color: var(--lime); }

    .footer-bottom {
      border-top: 1px solid var(--border);
      padding-top: 22px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 16px;
      flex-wrap: wrap;
    }
    .footer-bottom p {
      font-family: 'JetBrains Mono', monospace;
      font-size: 12px;
      color: var(--muted);
    }

    /* Mobile */
    #mobileMenu {
      display: none;
      background: var(--surface);
      border-top: 1px solid var(--border);
    }
    #mobileMenu .container { padding: 16px 28px; }
    #mobileMenu nav ul { list-style: none; display: flex; flex-direction: column; gap: 6px; }
    #mobileMenu nav ul li a { display: block; padding: 10px; color: var(--text-2); border-radius: var(--radius); font-size: 15px; }
    #mobileMenu nav ul li a:hover { background: var(--surface-2); color: var(--lime); }

    /* ===== RESPONSIVE ===== */
    @media (max-width: 1100px) {
      .cat-grid { grid-template-columns: repeat(3, 1fr); }
      .prod-grid { grid-template-columns: repeat(3, 1fr); }
    }
    @media (max-width: 860px) {
      nav.main-nav, .search-bar { display: none; }
      .mobile-toggle { display: grid; }
      .hero-grid { grid-template-columns: 1fr; gap: 40px; }
      .hero h1 { font-size: 38px; }
      .prod-grid { grid-template-columns: repeat(2, 1fr); }
      .cat-grid { grid-template-columns: repeat(2, 1fr); }
      .deal-block { grid-template-columns: 1fr; }
      .deal-img-wrap { height: 240px; }
      .deal-img-wrap::after { background: linear-gradient(to top, var(--surface) 0%, transparent 100%); }
      .testi-grid { grid-template-columns: 1fr; }
      .newsletter { grid-template-columns: 1fr; padding: 36px 28px; }
      .hero-stats { flex-wrap: wrap; gap: 18px; }
    }
    @media (max-width: 580px) {
      .hero h1 { font-size: 30px; }
      .prod-grid { grid-template-columns: 1fr; }
      .cat-grid { grid-template-columns: repeat(2, 1fr); }
    }
    @media (prefers-reduced-motion: reduce) { * { transition: none !important; animation: none !important; } }
  </style>
</head>
<body>

<header>
  <div class="top-bar">
    <span class="ticker-text">⚡ FREE SHIPPING OVER $100 &nbsp;&nbsp;·&nbsp;&nbsp; SS26 DROP IS LIVE &nbsp;&nbsp;·&nbsp;&nbsp; USE CODE NEXUS15 FOR 15% OFF YOUR FIRST ORDER &nbsp;&nbsp;·&nbsp;&nbsp; NEW ARRIVALS EVERY FRIDAY &nbsp;&nbsp;·&nbsp;&nbsp; ⚡ FREE SHIPPING OVER $100 &nbsp;&nbsp;·&nbsp;&nbsp; SS26 DROP IS LIVE &nbsp;&nbsp;·&nbsp;&nbsp;</span>
  </div>
  <div class="container header-inner">
    <div style="display:flex;align-items:center;gap:14px;">
      <button class="mobile-toggle" id="mobileToggle" aria-label="Open menu"><i class="fas fa-bars"></i></button>
      <a class="brand" href="#">
        <span class="brand-icon"></span>
        <span>Nexus<span class="accent">Shop</span></span>
      </a>
    </div>

    <nav class="main-nav" aria-label="Primary navigation">
      <ul>
        <li><a href="#"><i class="fas fa-home"></i> Home</a></li>
        <li><a href="#" id="catMenuBtn"><i class="fas fa-th-large"></i> Categories</a></li>
        <li><a href="#"><i class="fas fa-bolt"></i> Trending</a></li>
        <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
      </ul>
    </nav>

    <div style="display:flex;align-items:center;gap:12px;">
      <div class="search-bar" role="search">
        <input type="search" id="searchInput" placeholder="Search products..." aria-label="Search products"/>
        <button id="searchBtn" aria-label="Search"><i class="fas fa-search"></i></button>
      </div>
      <div class="hdr-actions">
        <a class="icon-btn" href="#" title="Account"><i class="far fa-user"></i></a>
        <a class="icon-btn" href="#" title="Wishlist"><i class="far fa-heart"></i></a>
        <a class="icon-btn" href="#" id="cartBtn" title="Cart" style="position:relative">
          <i class="fas fa-shopping-bag"></i>
          <span class="cart-badge" id="cartCount">0</span>
        </a>
      </div>
    </div>
  </div>
  <div id="mobileMenu">
    <div class="container">
      <nav>
        <ul>
          <li><a href="#">Home</a></li>
          <li><a href="#">Categories</a></li>
          <li><a href="#">Trending</a></li>
          <li><a href="#deals">Deals</a></li>
        </ul>
      </nav>
    </div>
  </div>
</header>

<main>
  <!-- HERO -->
  <section class="hero">
    <div class="container hero-grid">
      <div>
        <div class="hero-label">SS26 Drop · Live Now</div>
        <h1>The best price is <span class="hl">yours.</span></h1>
        <p class="hero-desc">Tech, fashion and accessories curated for people who care about what they buy — and how much they pay for it. New markdowns added daily.</p>
        <div class="hero-btns">
          <button class="btn btn-lime" id="shopNow">Shop the Drop <i class="fas fa-arrow-right"></i></button>
          <button class="btn btn-outline" id="exploreDeals">Flash Sale</button>
        </div>
        <div class="hero-stats">
          <div class="stat-item"><div class="num">48K+</div><div class="label">Products</div></div>
          <div class="stat-item"><div class="num">12K+</div><div class="label">Reviews</div></div>
          <div class="stat-item"><div class="num">99%</div><div class="label">Satisfied</div></div>
        </div>
      </div>
      <div class="hero-visual">
        <div class="hero-img-frame">
          <img src="https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=900&q=80" alt="Featured product collection"/>
        </div>
        <div class="float-tag tl">
          <div class="ft-label">Season</div>
          <div class="ft-val lime">SS26 · New</div>
        </div>
        <div class="float-tag br">
          <div class="ft-label">From only</div>
          <div class="ft-val gold">$999</div>
        </div>
      </div>
    </div>
  </section>

  <!-- CATEGORIES -->
  <section class="section">
    <div class="container">
      <div class="sec-head">
        <div>
          <div class="sec-eyebrow">Browse</div>
          <h2>Shop by category</h2>
        </div>
        <p class="sub">Six aisles, zero filler. Jump straight to what you came for.</p>
      </div>
      <div class="cat-grid" id="categoriesGrid" aria-live="polite"></div>
    </div>
  </section>

  <!-- PRODUCTS -->
  <section class="section" style="padding-top:0">
    <div class="container">
      <div class="sec-head">
        <div>
          <div class="sec-eyebrow">Right Now</div>
          <h2 id="prod-title">Trending products</h2>
        </div>
        <p class="sub">Ranked by what people actually added to cart this week.</p>
      </div>
      <div class="prod-grid" id="productsGrid" aria-live="polite"></div>
    </div>
  </section>

  <!-- DEAL OF THE DAY -->
  <section class="section" id="deals" style="padding-top:0">
    <div class="container">
      <div class="sec-head">
        <div>
          <div class="sec-eyebrow">Flash Sale</div>
          <h2>One deal. Today only.</h2>
        </div>
        <p class="sub">When the clock hits zero, the price tag flips back.</p>
      </div>
      <div class="deal-block">
        <div class="deal-img-wrap">
          <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=900&q=80" alt="MacBook Air M2"/>
        </div>
        <div class="deal-content">
          <div class="sec-eyebrow">Deal of the day</div>
          <h3>MacBook Air M2</h3>
          <p class="sub">Thin, light, powerful. M2 chip performance at a price you won't see again.</p>
          <div class="deal-timer">
            <div class="time-block"><div class="t-num" id="dealDays">0</div><div class="t-label">Days</div></div>
            <div class="time-block"><div class="t-num" id="dealHours">00</div><div class="t-label">Hours</div></div>
            <div class="time-block"><div class="t-num" id="dealMinutes">00</div><div class="t-label">Mins</div></div>
            <div class="time-block"><div class="t-num" id="dealSeconds">00</div><div class="t-label">Secs</div></div>
          </div>
          <div class="deal-price-row">
            <div class="big-price">$999</div>
            <div class="old-price">$1,199</div>
            <div class="deal-badge">−17%</div>
          </div>
          <div class="stock-bar">
            <div class="stock-label">Stock remaining: <span>12 units</span></div>
            <div class="stock-track"><div class="stock-fill"></div></div>
          </div>
          <button class="btn btn-lime" id="buyDeal"><i class="fas fa-bolt"></i> Buy Now</button>
        </div>
      </div>
    </div>
  </section>

  <!-- TESTIMONIALS -->
  <section class="section" style="padding-top:0">
    <div class="container">
      <div class="sec-head">
        <div>
          <div class="sec-eyebrow">Social Proof</div>
          <h2>What customers say</h2>
        </div>
        <p class="sub">Real reviews from verified buyers.</p>
      </div>
      <div class="testi-grid">
        <div class="testi-card">
          <div class="stars-sm">★★★★★</div>
          <p class="quote">Fast shipping and excellent customer support — the product exceeded my expectations. Would shop again without hesitation.</p>
          <div class="testi-author">
            <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80" alt="Ava Martin"/>
            <div><div class="name">Ava Martin</div><div class="verified">Verified buyer</div></div>
          </div>
        </div>
        <div class="testi-card">
          <div class="stars-sm">★★★★☆</div>
          <p class="quote">Great selection and the checkout was smooth. The dark theme makes it feel premium. Will absolutely shop again.</p>
          <div class="testi-author">
            <img src="https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=80&q=80" alt="Michael Lee"/>
            <div><div class="name">Michael Lee</div><div class="verified">Frequent buyer</div></div>
          </div>
        </div>
        <div class="testi-card">
          <div class="stars-sm">★★★★★</div>
          <p class="quote">Found a deal I'd been waiting months for. The countdown timer is dangerously effective. Ended up buying two things.</p>
          <div class="testi-author">
            <img src="https://images.unsplash.com/photo-1607746882042-944635dfe10e?auto=format&fit=crop&w=80&q=80" alt="Priya Shah"/>
            <div><div class="name">Priya Shah</div><div class="verified">Verified buyer</div></div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- NEWSLETTER -->
  <section class="section" style="padding-top:0">
    <div class="container">
      <div class="newsletter">
        <div>
          <div class="sec-eyebrow">Stay Sharp</div>
          <h3>Get the next markdown first.</h3>
          <p class="nl-sub">One email a week. New arrivals, real discounts, zero noise. Unsubscribe any time.</p>
        </div>
        <div>
          <form class="nl-form" id="newsletterForm" onsubmit="return false;">
            <input type="email" id="newsletterEmail" placeholder="your@email.com" aria-label="Email address" required/>
            <button class="btn btn-lime" type="submit" id="subscribeBtn">Subscribe <i class="fas fa-arrow-right"></i></button>
          </form>
          <div class="nl-msg" id="newsletterMsg"></div>
        </div>
      </div>
    </div>
  </section>
</main>

<footer>
  <div class="container">
    <div class="footer-inner">
      <div class="footer-brand">
        <a class="brand" href="#" style="font-size:18px;">
          <span class="brand-icon" style="width:24px;height:24px;"></span>
          <span>Nexus<span class="accent">Shop</span></span>
        </a>
        <p class="desc">A modern e-commerce demo. Dark, fast, and to the point.</p>
        <div class="footer-socials">
          <a class="icon-btn" href="#" title="Twitter"><i class="fab fa-twitter"></i></a>
          <a class="icon-btn" href="#" title="Instagram"><i class="fab fa-instagram"></i></a>
          <a class="icon-btn" href="#" title="GitHub"><i class="fab fa-github"></i></a>
        </div>
      </div>
      <div style="display:flex;gap:48px;flex-wrap:wrap;">
        <div class="footer-col">
          <h5>Company</h5>
          <a href="#">About</a>
          <a href="#">Careers</a>
          <a href="#">Press</a>
        </div>
        <div class="footer-col">
          <h5>Support</h5>
          <a href="#">Help Center</a>
          <a href="#">Shipping & Returns</a>
          <a href="#">Contact</a>
        </div>
        <div class="footer-col">
          <h5>Legal</h5>
          <a href="#">Privacy</a>
          <a href="#">Terms</a>
          <a href="#">Cookies</a>
        </div>
      </div>
    </div>
    <div class="footer-bottom">
      <p>© <span id="year"></span> NexusShop. All rights reserved.</p>
      <p>Built with HTML, CSS &amp; JavaScript.</p>
    </div>
  </div>
</footer>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous"/>

<script>
  const CATEGORIES = [
    { id:'phones',      name:'Smartphones',  icon:'fa-mobile-alt',  count:'140+' },
    { id:'laptops',     name:'Laptops',       icon:'fa-laptop',       count:'80+'  },
    { id:'clothing',    name:'Clothing',      icon:'fa-tshirt',       count:'320+' },
    { id:'gadgets',     name:'Gadgets',       icon:'fa-headphones',   count:'210+' },
    { id:'footwear',    name:'Footwear',      icon:'fa-shoe-prints',  count:'95+'  },
    { id:'accessories', name:'Accessories',   icon:'fa-watch',        count:'180+' }
  ];

  const PRODUCTS = [
    { id:1, title:'iPhone 14 Pro Max', price:1099, oldPrice:1199, rating:5, reviews:128, badge:'New', img:'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=600&q=80', category:'phones' },
    { id:2, title:'MacBook Pro 14"',   price:1999, rating:4,      reviews:86,  img:'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80', category:'laptops' },
    { id:3, title:'Apple Watch Series 8', price:349, oldPrice:399, rating:5, reviews:214, badge:'-25%', img:'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=600&q=80', category:'accessories' },
    { id:4, title:'Nike Air Max 270',  price:150,  rating:4,      reviews:53,  img:'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=600&q=80', category:'footwear' },
    { id:5, title:'Sony A7 IV Camera', price:2499, rating:5,      reviews:42,  img:'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80', category:'gadgets' },
    { id:6, title:'Chanel No. 5',      price:120,  rating:5,      reviews:189, img:'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80', category:'accessories' },
    { id:7, title:'Travel Backpack',   price:79,   oldPrice:99,  rating:4,    reviews:67, img:'https://images.unsplash.com/photo-1551232864-3f0890e580d9?auto=format&fit=crop&w=600&q=80', category:'accessories' },
    { id:8, title:'Sony WH-1000XM5',  price:399,  rating:5,      reviews:156, img:'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=600&q=80', category:'gadgets' }
  ];

  let cartCount = 0;
  const cartEl = document.getElementById('cartCount');
  const searchInput = document.getElementById('searchInput');

  function esc(s){ return String(s).replace(/[&<>"']/g, c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c])); }

  function renderCategories(){
    const g = document.getElementById('categoriesGrid');
    g.innerHTML = '';
    CATEGORIES.forEach(c => {
      const el = document.createElement('div');
      el.className = 'cat-card';
      el.innerHTML = `<div class="ci"><i class="fas ${c.icon}"></i></div><h4>${c.name}</h4><span class="cnt">${c.count} items</span>`;
      el.addEventListener('click', () => {
        searchInput.value = c.name;
        filterProducts(c.name);
        document.getElementById('prod-title').scrollIntoView({behavior:'smooth',block:'start'});
      });
      g.appendChild(el);
    });
  }

  function renderProducts(list){
    const g = document.getElementById('productsGrid');
    g.innerHTML = '';
    if(!list.length){ g.innerHTML = '<p style="color:var(--muted);grid-column:1/-1;text-align:center;padding:40px 0;font-family:\'JetBrains Mono\',monospace;font-size:13px;">No products found.</p>'; return; }
    list.forEach(p => {
      const el = document.createElement('article');
      el.className = 'product';
      const isNew = p.badge === 'New';
      const isSale = p.badge && !isNew;
      el.innerHTML = `
        <div class="media">
          <img src="${p.img}" alt="${esc(p.title)}" loading="lazy"/>
          ${p.badge ? `<div class="prod-badge ${isNew?'new-badge':'sale-badge'}">${p.badge}</div>` : ''}
          <button class="prod-wish" aria-label="Add to wishlist"><i class="far fa-heart"></i></button>
          <div class="ticker-bar">
            <div class="tb-price">$${p.price.toLocaleString()}${p.oldPrice?`<span style="text-decoration:line-through;opacity:.6;margin-left:6px;font-size:11px">$${p.oldPrice.toLocaleString()}</span>`:''}</div>
            <button class="tb-btn add-btn" data-id="${p.id}"><i class="fas fa-cart-plus"></i> Add to cart</button>
          </div>
        </div>
        <div class="prod-body">
          <div class="prod-cat">${p.category}</div>
          <h5>${esc(p.title)}</h5>
          <div class="prod-meta">
            <div class="prod-price">
              <span class="cur">$${p.price.toLocaleString()}</span>
              ${p.oldPrice ? `<span class="old">$${p.oldPrice.toLocaleString()}</span>` : ''}
            </div>
            <div class="stars">${'★'.repeat(Math.round(p.rating))}<span style="color:var(--muted);font-size:10px;margin-left:3px">(${p.reviews})</span></div>
          </div>
        </div>
      `;
      g.appendChild(el);
    });
    g.querySelectorAll('.add-btn').forEach(btn => btn.addEventListener('click', e => {
      e.stopPropagation();
      addToCart(Number(btn.dataset.id), btn);
    }));
  }

  function addToCart(id, btn){
    if(!PRODUCTS.find(x=>x.id===id)) return;
    cartCount++;
    cartEl.textContent = cartCount;
    if(btn){ const orig=btn.innerHTML; btn.innerHTML='Added ✓'; btn.disabled=true; setTimeout(()=>{btn.innerHTML=orig;btn.disabled=false;},1200); }
  }

  function filterProducts(q){
    const s=String(q||'').trim().toLowerCase();
    renderProducts(s ? PRODUCTS.filter(p=>p.title.toLowerCase().includes(s)||p.category.toLowerCase().includes(s)) : PRODUCTS);
  }

  document.getElementById('searchBtn').addEventListener('click', ()=>filterProducts(searchInput.value));
  searchInput.addEventListener('keydown', e=>{ if(e.key==='Enter') filterProducts(e.target.value); });

  document.getElementById('mobileToggle').addEventListener('click', ()=>{
    const m=document.getElementById('mobileMenu');
    m.style.display = m.style.display==='block' ? 'none' : 'block';
  });

  document.getElementById('newsletterForm').addEventListener('submit', e=>{
    e.preventDefault();
    const email = document.getElementById('newsletterEmail').value.trim();
    const msg = document.getElementById('newsletterMsg');
    if(!email||!email.includes('@')){ msg.style.display='block'; msg.style.color='var(--danger)'; msg.textContent='Please enter a valid email.'; return; }
    msg.style.display='block'; msg.style.color='var(--lime)'; msg.textContent='↳ Subscribed. Watch your inbox.';
    document.getElementById('newsletterEmail').value='';
    setTimeout(()=>msg.style.display='none', 3000);
  });

  (function dealTimer(){
    const target = new Date(Date.now() + (24*60+36)*60*1000);
    function tick(){
      const d=target-Date.now(), days=Math.floor(d/86400000), h=Math.floor((d%86400000)/3600000), m=Math.floor((d%3600000)/60000), s=Math.floor((d%60000)/1000);
      document.getElementById('dealDays').textContent=days;
      document.getElementById('dealHours').textContent=String(h).padStart(2,'0');
      document.getElementById('dealMinutes').textContent=String(m).padStart(2,'0');
      document.getElementById('dealSeconds').textContent=String(s).padStart(2,'0');
      if(d<=0) clearInterval(t);
    }
    tick(); const t=setInterval(tick,1000);
  })();

  document.getElementById('shopNow').addEventListener('click',()=>document.getElementById('prod-title').scrollIntoView({behavior:'smooth',block:'start'}));
  document.getElementById('exploreDeals').addEventListener('click',()=>document.getElementById('deals').scrollIntoView({behavior:'smooth'}));
  document.getElementById('buyDeal').addEventListener('click',()=>{ cartCount++; cartEl.textContent=cartCount; alert('Deal added to cart (demo).'); });
  document.getElementById('catMenuBtn')?.addEventListener('click',e=>{ e.preventDefault(); document.getElementById('categoriesGrid').scrollIntoView({behavior:'smooth'}); });

  document.getElementById('year').textContent = new Date().getFullYear();
  renderCategories();
  renderProducts(PRODUCTS);
</script>
</body>
</html>
