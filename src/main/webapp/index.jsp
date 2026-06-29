<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>NexusShop — Modern E‑Commerce</title>

    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@500;600;700&family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" integrity="" crossorigin="anonymous">

    <style>
        :root {
            --ink: #10242B;
            --ink-2: #1B3A44;
            --paper: #ffffff;
            --canvas: #EEF2F1;
            --canvas-2: #E3EAE8;
            --amber: #F2A93B;
            --amber-ink: #4A3007;
            --coral: #E8553C;
            --line: #D9E1DE;
            --muted: #5C7570;
            --radius: 16px;
            --container: 1200px;
        }

        * { box-sizing: border-box; }
        html, body { height: 100%; }

        body {
            margin: 0;
            font-family: 'Inter', system-ui, sans-serif;
            color: var(--ink);
            background: var(--canvas);
            -webkit-font-smoothing: antialiased;
            line-height: 1.5;
        }

        h1, h2, h3, h4, .brand, nav.main-nav li a {
            font-family: 'Space Grotesk', sans-serif;
        }

        .mono { font-family: 'IBM Plex Mono', monospace; }

        a { color: inherit; text-decoration: none; }

        .container {
            width: 100%;
            max-width: var(--container);
            margin: 0 auto;
            padding: 0 24px;
        }

        .eyebrow {
            font-family: 'IBM Plex Mono', monospace;
            font-size: 12px;
            letter-spacing: 0.14em;
            text-transform: uppercase;
            color: var(--coral);
            font-weight: 600;
        }

        /* ===== Header ===== */
        header {
            position: sticky;
            top: 0;
            z-index: 40;
            background: rgba(238, 242, 241, 0.92);
            backdrop-filter: blur(8px);
            border-bottom: 1px solid var(--line);
        }

        .ticker-rule {
            height: 6px;
            width: 100%;
            background: repeating-linear-gradient(90deg, var(--amber) 0 18px, var(--coral) 18px 22px, transparent 22px 40px);
            opacity: 0.9;
        }

        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 18px;
            padding: 16px 0;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 700;
            font-size: 21px;
            color: var(--ink);
            letter-spacing: -0.01em;
        }

        .brand .stub {
            width: 26px; height: 26px;
            background: var(--ink);
            position: relative;
            clip-path: polygon(0 0, 70% 0, 100% 50%, 70% 100%, 0 100%);
            display: inline-block;
        }
        .brand .stub::after {
            content: "";
            position: absolute;
            left: 6px; top: 50%;
            width: 5px; height: 5px;
            background: var(--amber);
            border-radius: 50%;
            transform: translateY(-50%);
        }

        nav.main-nav ul {
            display: flex;
            gap: 6px;
            list-style: none;
            margin: 0;
            padding: 0;
            align-items: center;
        }

        nav.main-nav li a {
            display: flex;
            gap: 8px;
            align-items: center;
            padding: 9px 13px;
            border-radius: 999px;
            color: var(--ink);
            font-weight: 500;
            font-size: 14.5px;
            transition: background .15s ease, color .15s ease;
        }

        nav.main-nav li a:hover {
            background: var(--ink);
            color: var(--canvas);
        }

        .search {
            display: flex;
            align-items: center;
            gap: 8px;
            background: var(--paper);
            padding: 9px 8px 9px 16px;
            border-radius: 999px;
            min-width: 250px;
            border: 1px solid var(--line);
        }

        .search input {
            border: 0;
            background: transparent;
            outline: none;
            width: 100%;
            font-size: 14px;
            font-family: 'Inter', sans-serif;
            color: var(--ink);
        }

        .search button {
            background: var(--ink);
            color: var(--canvas);
            border: 0;
            width: 32px; height: 32px;
            border-radius: 50%;
            cursor: pointer;
            display: grid;
            place-items: center;
            flex-shrink: 0;
        }

        .icon-btn {
            background: transparent;
            border: 0;
            cursor: pointer;
            color: var(--ink);
            font-size: 16px;
            width: 38px; height: 38px;
            border-radius: 50%;
            display: grid;
            place-items: center;
            transition: background .15s ease;
        }
        .icon-btn:hover { background: var(--canvas-2); }

        .header-actions { display: flex; align-items: center; gap: 4px; }

        .cart {
            position: relative;
            display: inline-flex;
            align-items: center;
        }

        .cart-count {
            position: absolute;
            top: -2px;
            right: -2px;
            background: var(--coral);
            color: white;
            font-family: 'IBM Plex Mono', monospace;
            font-size: 11px;
            font-weight: 600;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            display: inline-grid;
            place-items: center;
        }

        .mobile-toggle {
            display: none;
            border: 0;
            background: transparent;
            font-size: 20px;
            cursor: pointer;
            color: var(--ink);
        }

        /* ===== Hero ===== */
        .hero {
            padding: 64px 0 56px;
        }
        .hero-grid {
            display: grid;
            grid-template-columns: 1.05fr 0.95fr;
            gap: 48px;
            align-items: center;
        }
        .hero h1 {
            font-size: 46px;
            line-height: 1.05;
            margin: 14px 0 18px;
            letter-spacing: -0.02em;
            font-weight: 700;
        }
        .hero h1 em {
            font-style: normal;
            color: var(--coral);
        }
        .hero p.lede {
            margin: 0 0 28px;
            color: var(--muted);
            max-width: 460px;
            font-size: 16px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 13px 24px;
            border-radius: 999px;
            font-weight: 600;
            font-size: 14.5px;
            cursor: pointer;
            border: 0;
            font-family: 'Inter', sans-serif;
            transition: transform .15s ease, box-shadow .15s ease;
        }
        .btn:hover { transform: translateY(-2px); }

        .btn-primary {
            background: var(--ink);
            color: var(--canvas);
        }
        .btn-primary:hover { box-shadow: 0 10px 24px rgba(16,36,43,0.25); }

        .btn-ghost {
            background: transparent;
            border: 1.5px solid var(--ink);
            color: var(--ink);
        }

        .hero-visual {
            position: relative;
            border-radius: 22px;
            overflow: hidden;
            aspect-ratio: 4/3.4;
            background: var(--ink);
        }
        .hero-visual img {
            width: 100%; height: 100%;
            object-fit: cover;
            display: block;
            opacity: 0.92;
        }

        /* Signature: the swing tag */
        .swing-tag {
            position: absolute;
            background: var(--amber);
            color: var(--amber-ink);
            font-family: 'IBM Plex Mono', monospace;
            font-weight: 600;
            padding: 10px 18px 10px 26px;
            clip-path: polygon(16px 0, 100% 0, 100% 100%, 16px 100%, 0 50%);
            font-size: 14px;
            box-shadow: 0 10px 22px rgba(0,0,0,0.18);
        }
        .swing-tag::before {
            content: "";
            position: absolute;
            left: 7px; top: 50%;
            width: 6px; height: 6px;
            background: var(--ink);
            border-radius: 50%;
            transform: translateY(-50%);
        }
        .hero-visual .swing-tag {
            top: 22px; left: -10px;
            transform: rotate(-4deg);
        }
        .hero-visual .tag-bottom {
            bottom: 22px; right: -10px;
            transform: rotate(3deg);
            background: var(--paper);
            color: var(--ink);
        }
        .tag-bottom .strike { text-decoration: line-through; color: var(--muted); margin-right: 6px; font-weight: 500; }

        /* ===== Sections ===== */
        .section { padding: 64px 0; }
        .section-head {
            display: flex;
            align-items: baseline;
            justify-content: space-between;
            margin-bottom: 28px;
            gap: 20px;
            flex-wrap: wrap;
        }
        .section-head h2 { font-size: 28px; margin: 6px 0 0; letter-spacing: -0.01em; }
        .section-head .sub { color: var(--muted); font-size: 14px; max-width: 420px; }

        .grid { display: grid; gap: 20px; }

        /* Categories — ticket strip */
        .categories { grid-template-columns: repeat(6, 1fr); }

        .cat-card {
            background: var(--paper);
            border: 1px solid var(--line);
            border-radius: 14px;
            padding: 20px 16px;
            text-align: left;
            cursor: pointer;
            position: relative;
            transition: transform .18s ease, border-color .18s ease;
            overflow: hidden;
        }
        .cat-card::after {
            content: "";
            position: absolute;
            top: 50%; right: -9px;
            width: 18px; height: 18px;
            background: var(--canvas);
            border-radius: 50%;
            transform: translateY(-50%);
            border: 1px solid var(--line);
        }
        .cat-card:hover {
            transform: translateY(-5px);
            border-color: var(--amber);
        }
        .cat-card .icon {
            font-size: 20px;
            color: var(--coral);
            margin-bottom: 10px;
            display: block;
        }
        .cat-card h4 { margin: 0; font-size: 14.5px; font-weight: 600; }
        .cat-card .go {
            font-family: 'IBM Plex Mono', monospace;
            font-size: 11px;
            color: var(--muted);
            margin-top: 4px;
            display: block;
        }

        /* Products */
        .products { grid-template-columns: repeat(4, 1fr); }

        .product {
            background: var(--paper);
            border: 1px solid var(--line);
            border-radius: 16px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            position: relative;
            transition: box-shadow .2s ease, transform .2s ease;
        }
        .product:hover {
            box-shadow: 0 16px 32px rgba(16,36,43,0.10);
            transform: translateY(-4px);
        }

        .product .media { position: relative; }
        .product img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            display: block;
        }

        .product .badge-tag {
            position: absolute;
            top: 14px; left: -2px;
            transform: rotate(-3deg);
        }

        .product-body {
            padding: 16px 16px 6px;
            display: flex;
            flex-direction: column;
            gap: 6px;
            flex: 1;
        }

        .product .cat-label {
            font-family: 'IBM Plex Mono', monospace;
            font-size: 11px;
            color: var(--coral);
            text-transform: uppercase;
            letter-spacing: 0.06em;
        }

        .product h5 { margin: 0; font-size: 15.5px; font-weight: 600; }

        .price-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 8px;
            margin-top: 4px;
        }

        .price {
            font-family: 'IBM Plex Mono', monospace;
            font-weight: 600;
            color: var(--ink);
            font-size: 15px;
        }

        .old-price {
            font-family: 'IBM Plex Mono', monospace;
            color: var(--muted);
            text-decoration: line-through;
            font-weight: 500;
            font-size: 12.5px;
        }

        .rating { color: var(--amber); font-size: 13px; }

        .product-footer {
            padding: 14px 16px 16px;
            display: flex;
            gap: 10px;
        }

        .add-btn {
            flex: 1;
            background: var(--ink);
            color: var(--canvas);
            border: 0;
            padding: 11px;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 600;
            font-size: 13.5px;
            font-family: 'Inter', sans-serif;
            transition: background .15s ease;
        }
        .add-btn:hover { background: var(--ink-2); }
        .add-btn:disabled { background: var(--muted); cursor: default; }

        .wish-btn {
            background: transparent;
            border: 1px solid var(--line);
            padding: 8px 11px;
            border-radius: 10px;
            cursor: pointer;
            color: var(--ink);
        }
        .wish-btn:hover { border-color: var(--coral); color: var(--coral); }

        /* ===== Deal ===== */
        .deal {
            display: flex;
            gap: 0;
            background: var(--ink);
            color: var(--canvas);
            border-radius: 20px;
            overflow: hidden;
            align-items: stretch;
        }

        .deal img {
            width: 46%;
            object-fit: cover;
            display: block;
            filter: saturate(0.92);
        }

        .deal .content { padding: 36px 38px; flex: 1; }
        .deal .eyebrow { color: var(--amber); }
        .deal h3 { margin: 10px 0 6px; font-size: 26px; }
        .deal p.muted { color: #A9C2BD; margin: 0 0 20px; }

        .timer { display: flex; gap: 10px; margin: 0 0 24px; }

        .time-box {
            background: rgba(255,255,255,0.08);
            border: 1px solid rgba(255,255,255,0.14);
            color: white;
            padding: 12px 14px;
            border-radius: 10px;
            min-width: 64px;
            text-align: center;
            font-family: 'IBM Plex Mono', monospace;
        }
        .time-box div:first-child { font-size: 19px; font-weight: 600; }
        .time-box div:last-child { font-size: 10.5px; opacity: .7; letter-spacing: 0.06em; text-transform: uppercase; margin-top: 2px; }

        .deal-price-row { display: flex; align-items: center; gap: 14px; }
        .deal .price { font-size: 26px; color: white; }
        .deal .old-price { color: #7E9C96; font-size: 16px; }

        .deal-discount {
            background: var(--coral);
            color: white;
            padding: 6px 12px;
            border-radius: 999px;
            font-weight: 600;
            font-family: 'IBM Plex Mono', monospace;
            font-size: 13px;
        }

        .deal p.stock { margin-top: 14px; color: #C9DAD6; font-size: 14px; }
        .deal p.stock strong { color: var(--amber); }

        /* ===== Testimonials ===== */
        .testimonials {
            display: flex;
            gap: 16px;
            overflow-x: auto;
            padding: 4px 4px 14px;
        }

        .testimonial {
            min-width: 320px;
            background: var(--paper);
            border: 1px solid var(--line);
            padding: 22px;
            border-radius: 16px;
        }
        .testimonial p { font-size: 14.5px; color: var(--ink); }

        /* ===== Newsletter ===== */
        .newsletter {
            background: var(--ink);
            color: white;
            border-radius: 20px;
            padding: 44px 32px;
            text-align: center;
        }
        .newsletter .eyebrow { color: var(--amber); }
        .newsletter h3 { margin: 10px 0 6px; font-size: 26px; }
        .newsletter p.lede2 { color: #A9C2BD; margin: 0 0 26px; }

        .newsletter form {
            display: flex;
            justify-content: center;
            gap: 0;
            flex-wrap: wrap;
            max-width: 460px;
            margin: 0 auto;
        }

        .newsletter input {
            padding: 14px 18px;
            border-radius: 999px 0 0 999px;
            border: 1px solid rgba(255,255,255,0.2);
            background: rgba(255,255,255,0.06);
            color: white;
            flex: 1;
            min-width: 200px;
            outline: none;
            font-family: 'Inter', sans-serif;
        }
        .newsletter input::placeholder { color: #8FAFA9; }
        .newsletter button {
            border-radius: 0 999px 999px 0;
        }

        /* ===== Footer ===== */
        footer {
            margin-top: 24px;
            padding: 44px 0 36px;
            color: var(--muted);
            font-size: 14px;
        }
        footer .brand { color: var(--ink); }

        /* utils */
        .muted { color: var(--muted); }

        /* Responsive */
        @media (max-width:1200px) {
            .categories { grid-template-columns: repeat(3, 1fr); }
            .products { grid-template-columns: repeat(3, 1fr); }
        }

        @media (max-width:900px) {
            nav.main-nav { display: none; }
            .mobile-toggle { display: inline-block; }
            .hero-grid { grid-template-columns: 1fr; }
            .hero h1 { font-size: 36px; }
            .products { grid-template-columns: repeat(2, 1fr); }
            .categories { grid-template-columns: repeat(2, 1fr); }
            .deal { flex-direction: column; }
            .deal img { width: 100%; height: 220px; }
        }

        @media (max-width:600px) {
            .hero h1 { font-size: 30px; }
            .products { grid-template-columns: 1fr; }
            .categories { grid-template-columns: 1fr; }
            .search { display: none; }
        }

        @media (prefers-reduced-motion: reduce) {
            * { transition: none !important; }
        }
    </style>
</head>

<body>
    <header>
        <div class="ticker-rule"></div>
        <div class="container header-inner" role="banner">
            <div style="display:flex;align-items:center;gap:18px;">
                <button class="mobile-toggle" id="mobileToggle" aria-label="Open menu"><em class="fas fa-bars"></em></button>
                <a class="brand" href="#">
                    <span class="stub"></span>
                    <span>NexusShop</span>
                </a>
            </div>

            <nav class="main-nav" id="mainNav" aria-label="Primary navigation">
                <ul>
                    <li><a href="#"><em class="fas fa-home"></em> Home</a></li>
                    <li class="has-dropdown" aria-haspopup="true">
                        <a href="#" id="catMenuBtn"><em class="fas fa-th-large"></em> Categories</a>
                    </li>
                    <li><a href="#"><em class="fas fa-fire"></em> Trending</a></li>
                    <li><a href="#deals"><em class="fas fa-tag"></em> Deals</a></li>
                    <li><a href="#about"><em class="fas fa-info-circle"></em> About</a></li>
                </ul>
            </nav>

            <div style="display:flex;align-items:center;gap:14px;">
                <div class="search" role="search" aria-label="Product search">
                    <input type="search" id="searchInput" placeholder="Search products, categories..." aria-label="Search products" />
                    <button id="searchBtn" aria-label="Search"><em class="fas fa-search"></em></button>
                </div>

                <div class="header-actions" role="group" aria-label="Header actions">
                    <a class="icon-btn" title="Account" href="#"><em class="far fa-user"></em></a>
                    <a class="icon-btn" title="Wishlist" href="#"><em class="far fa-heart"></em></a>
                    <a class="icon-btn cart" href="#" id="cartBtn" title="View cart" aria-label="Cart">
                        <em class="fas fa-shopping-cart"></em>
                        <span class="cart-count" id="cartCount">0</span>
                    </a>
                </div>
            </div>
        </div>

        <div id="mobileMenu" style="display:none; background:var(--paper); border-top:1px solid var(--line);">
            <div class="container" style="padding:14px 0;">
                <nav aria-label="Mobile navigation">
                    <ul style="list-style:none;padding:0;margin:0;display:flex;flex-direction:column;gap:10px;">
                        <li><a href="#">Home</a></li>
                        <li><a href="#">Categories</a></li>
                        <li><a href="#">Trending</a></li>
                        <li><a href="#deals">Deals</a></li>
                        <li><a href="#about">About</a></li>
                    </ul>
                </nav>
            </div>
        </div>
    </header>

    <main>
        <!-- Hero -->
        <section class="hero">
            <div class="container hero-grid">
                <div>
                    <span class="eyebrow">SS26 Drop · Live now</span>
                    <h1>Everything's got a price tag. <em>Yours is the best one.</em></h1>
                    <p class="lede">Tech, fashion and accessories curated for people who like a good deal as much as a good product. New markdowns added daily.</p>
                    <div>
                        <button class="btn btn-primary" id="shopNow">Shop the drop <em class="fas fa-arrow-right"></em></button>
                        <button class="btn btn-ghost" id="exploreDeals">See flash sale</button>
                    </div>
                </div>
                <div class="hero-visual">
                    <img src="https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=900&q=80" alt="Featured product collection">
                    <div class="swing-tag">NEW · SS26</div>
                    <div class="swing-tag tag-bottom"><span class="strike">$1,199</span>$999</div>
                </div>
            </div>
        </section>

        <!-- Categories -->
        <section class="section container" aria-labelledby="cat-title">
            <div class="section-head">
                <div>
                    <span class="eyebrow">Browse</span>
                    <h2 id="cat-title">Shop by category</h2>
                </div>
                <p class="sub">Six aisles, zero filler — jump straight to what you came for.</p>
            </div>

            <div class="grid categories" id="categoriesGrid" aria-live="polite"></div>
        </section>

        <!-- Products -->
        <section class="section container" aria-labelledby="prod-title">
            <div class="section-head">
                <div>
                    <span class="eyebrow">Right now</span>
                    <h2 id="prod-title">Trending products</h2>
                </div>
                <p class="sub">Ranked by what people actually added to cart this week.</p>
            </div>

            <div class="grid products" id="productsGrid" aria-live="polite"></div>
        </section>

        <!-- Deals -->
        <section id="deals" class="section container" aria-labelledby="deals-title">
            <div class="section-head">
                <div>
                    <span class="eyebrow">Flash sale</span>
                    <h2 id="deals-title">One deal. Today only.</h2>
                </div>
                <p class="sub">When the clock hits zero, the price tag flips back.</p>
            </div>

            <div class="deal">
                <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80" alt="MacBook Air M2">
                <div class="content">
                    <span class="eyebrow">Deal of the day</span>
                    <h3>MacBook Air M2</h3>
                    <p class="muted">Thin, light and powerful — now with M2 performance.</p>

                    <div class="timer" aria-hidden="false">
                        <div class="time-box">
                            <div id="dealDays">0</div>
                            <div>Days</div>
                        </div>
                        <div class="time-box">
                            <div id="dealHours">00</div>
                            <div>Hours</div>
                        </div>
                        <div class="time-box">
                            <div id="dealMinutes">00</div>
                            <div>Mins</div>
                        </div>
                        <div class="time-box">
                            <div id="dealSeconds">00</div>
                            <div>Secs</div>
                        </div>
                    </div>

                    <div class="deal-price-row">
                        <div class="price">$999 <span class="old-price">$1,199</span></div>
                        <div class="deal-discount">−17%</div>
                    </div>

                    <p class="stock">Only <strong>12</strong> items left at this price.</p>
                    <div style="margin-top:20px;">
                        <button class="btn btn-primary" id="buyDeal">Buy now</button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Testimonials -->
        <section class="section container" aria-labelledby="test-title">
            <div class="section-head">
                <div>
                    <span class="eyebrow">Word on the street</span>
                    <h2 id="test-title">What customers say</h2>
                </div>
                <p class="sub">Real reviews from verified buyers.</p>
            </div>

            <div class="testimonials" id="testimonials">
                <div class="testimonial">
                    <div class="rating">★★★★★</div>
                    <p>Fast shipping and excellent customer support — the product exceeded my expectations.</p>
                    <div style="display:flex;align-items:center;gap:10px">
                        <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80" alt="avatar" style="width:40px;height:40px;border-radius:50%;object-fit:cover">
                        <div>
                            <div style="font-weight:600">Ava Martin</div>
                            <div class="muted mono" style="font-size:12px">Verified buyer</div>
                        </div>
                    </div>
                </div>

                <div class="testimonial">
                    <div class="rating">★★★★☆</div>
                    <p>Great selection and the checkout was smooth. Will shop again.</p>
                    <div style="display:flex;align-items:center;gap:10px">
                        <img src="https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=80&q=80" alt="avatar" style="width:40px;height:40px;border-radius:50%;object-fit:cover">
                        <div>
                            <div style="font-weight:600">Michael Lee</div>
                            <div class="muted mono" style="font-size:12px">Frequent buyer</div>
                        </div>
                    </div>
                </div>

                <div class="testimonial">
                    <div class="rating">★★★★★</div>
                    <p>Found a deal I'd been waiting months for. The countdown timer is dangerously effective.</p>
                    <div style="display:flex;align-items:center;gap:10px">
                        <img src="https://images.unsplash.com/photo-1607746882042-944635dfe10e?auto=format&fit=crop&w=80&q=80" alt="avatar" style="width:40px;height:40px;border-radius:50%;object-fit:cover">
                        <div>
                            <div style="font-weight:600">Priya Shah</div>
                            <div class="muted mono" style="font-size:12px">Verified buyer</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Newsletter -->
        <section class="section container" aria-labelledby="news-title">
            <div class="newsletter" id="newsletter">
                <span class="eyebrow">Stay sharp</span>
                <h3 id="news-title">Get the next markdown first</h3>
                <p class="lede2">One email a week. New arrivals, real discounts, no noise.</p>
                <form id="newsletterForm" onsubmit="return false;">
                    <input id="newsletterEmail" type="email" placeholder="Enter your email" aria-label="Email address" required>
                    <button class="btn btn-primary" id="subscribeBtn">Subscribe</button>
                </form>
                <div id="newsletterMsg" class="mono" style="margin-top:14px;font-size:13.5px;display:none"></div>
            </div>
        </section>
    </main>

    <footer>
        <div class="container" style="display:flex;flex-wrap:wrap;gap:28px;align-items:flex-start;justify-content:space-between">
            <div style="max-width:360px">
                <div class="brand" style="font-size:18px"><span class="stub" style="width:20px;height:20px;"></span>NexusShop</div>
                <p class="muted" style="margin-top:10px">A modern e-commerce demo built with HTML, CSS &amp; JavaScript.</p>
                <div style="margin-top:14px;display:flex;gap:6px">
                    <a class="icon-btn" href="#" title="Facebook"><em class="fab fa-facebook"></em></a>
                    <a class="icon-btn" href="#" title="Twitter"><em class="fab fa-twitter"></em></a>
                    <a class="icon-btn" href="#" title="Instagram"><em class="fab fa-instagram"></em></a>
                </div>
            </div>

            <div style="display:flex;gap:40px;flex:1;justify-content:flex-end;flex-wrap:wrap">
                <div>
                    <div style="font-weight:600;margin-bottom:10px;color:var(--ink)">Company</div>
                    <div class="muted" style="line-height:1.9">About<br>Careers<br>Press</div>
                </div>
                <div>
                    <div style="font-weight:600;margin-bottom:10px;color:var(--ink)">Support</div>
                    <div class="muted" style="line-height:1.9">Help Center<br>Shipping &amp; Returns<br>Contact</div>
                </div>
            </div>
        </div>

        <div style="text-align:center;margin-top:26px;color:var(--muted);font-size:13px" class="mono">© <span id="year"></span> NexusShop. All rights reserved.</div>
    </footer>

    <script>
        const CATEGORIES = [
            { id: 'phones', name: 'Smartphones', icon: 'fa-mobile-alt' },
            { id: 'laptops', name: 'Laptops', icon: 'fa-laptop' },
            { id: 'clothing', name: 'Clothing', icon: 'fa-tshirt' },
            { id: 'gadgets', name: 'Gadgets', icon: 'fa-headphones' },
            { id: 'footwear', name: 'Footwear', icon: 'fa-shoe-prints' },
            { id: 'accessories', name: 'Accessories', icon: 'fa-watch' }
        ];

        const PRODUCTS = [
            { id: 1, title: 'iPhone 14 Pro Max', price: 1099, oldPrice: 1199, rating: 5, reviews: 128, badge: 'New', img: 'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=600&q=80', category: 'phones' },
            { id: 2, title: 'MacBook Pro 14"', price: 1999, rating: 4, reviews: 86, img: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80', category: 'laptops' },
            { id: 3, title: 'Apple Watch Series 8', price: 349, oldPrice: 399, rating: 5, reviews: 214, badge: '-25%', img: 'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=600&q=80', category: 'accessories' },
            { id: 4, title: 'Nike Air Max 270', price: 150, rating: 4, reviews: 53, img: 'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=600&q=80', category: 'footwear' },
            { id: 5, title: 'Sony A7 IV Camera', price: 2499, rating: 5, reviews: 42, img: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80', category: 'gadgets' },
            { id: 6, title: 'Chanel No. 5', price: 120, rating: 5, reviews: 189, img: 'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80', category: 'accessories' },
            { id: 7, title: 'Travel Backpack', price: 79, oldPrice: 99, rating: 4, reviews: 67, img: 'https://images.unsplash.com/photo-1551232864-3f0890e580d9?auto=format&fit=crop&w=600&q=80', category: 'accessories' },
            { id: 8, title: 'Sony WH-1000XM5', price: 399, rating: 5, reviews: 156, img: 'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=600&q=80', category: 'gadgets' }
        ];

        const categoriesGrid = document.getElementById('categoriesGrid');
        const productsGrid = document.getElementById('productsGrid');
        const cartCountEl = document.getElementById('cartCount');
        const searchInput = document.getElementById('searchInput');

        let cartCount = 0;

        function renderCategories() {
            categoriesGrid.innerHTML = '';
            CATEGORIES.forEach(cat => {
                const el = document.createElement('div');
                el.className = 'cat-card';
                el.innerHTML = `
                    <em class="icon fas ${cat.icon}"></em>
                    <h4>${cat.name}</h4>
                    <span class="go mono">Explore →</span>
                `;
                el.addEventListener('click', () => {
                    searchInput.value = cat.name;
                    filterProducts(cat.name);
                    window.scrollTo({ top: document.getElementById('prod-title').offsetTop - 80, behavior: 'smooth' });
                });
                categoriesGrid.appendChild(el);
            });
        }

        function renderProducts(list) {
            productsGrid.innerHTML = '';
            list.forEach(p => {
                const el = document.createElement('article');
                el.className = 'product';
                el.innerHTML = `
                    <div class="media">
                        <img src="${p.img}" alt="${escapeHtml(p.title)}">
                        ${p.badge ? `<div class="swing-tag badge-tag" style="background:${p.badge.startsWith('-') ? 'var(--coral)' : 'var(--amber)'};color:${p.badge.startsWith('-') ? '#fff' : 'var(--amber-ink)'}">${p.badge}</div>` : ''}
                    </div>
                    <div class="product-body">
                        <div class="cat-label">${p.category}</div>
                        <h5>${escapeHtml(p.title)}</h5>
                        <div class="price-row">
                            <div>
                                <span class="price">$${p.price.toLocaleString()}</span>
                                ${p.oldPrice ? `<span class="old-price">$${p.oldPrice.toLocaleString()}</span>` : ''}
                            </div>
                            <div class="rating">${'★'.repeat(Math.round(p.rating))}<span class="muted mono" style="font-size:11px"> (${p.reviews})</span></div>
                        </div>
                    </div>
                    <div class="product-footer">
                        <button class="add-btn" data-id="${p.id}"><em class="fas fa-cart-plus"></em> Add to cart</button>
                        <button class="wish-btn" aria-label="Add to wishlist"><em class="far fa-heart"></em></button>
                    </div>
                `;
                productsGrid.appendChild(el);
            });

            productsGrid.querySelectorAll('.add-btn').forEach(btn => {
                btn.addEventListener('click', () => addToCart(Number(btn.dataset.id)));
            });
        }

        function escapeHtml(text) {
            return String(text).replace(/[&<>"']/g, s => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[s]));
        }

        function addToCart(productId) {
            const p = PRODUCTS.find(x => x.id === productId);
            if (!p) return;
            cartCount++;
            cartCountEl.textContent = cartCount;
            const btn = document.querySelector(`.add-btn[data-id="${productId}"]`);
            if (btn) {
                const original = btn.innerHTML;
                btn.innerHTML = 'Added ✓';
                btn.disabled = true;
                setTimeout(() => { btn.innerHTML = original; btn.disabled = false; }, 1200);
            }
        }

        function updateCartCount() { cartCountEl.textContent = cartCount; }

        function filterProducts(query) {
            const q = String(query || '').trim().toLowerCase();
            if (!q) { renderProducts(PRODUCTS); return; }
            const filtered = PRODUCTS.filter(p => p.title.toLowerCase().includes(q) || p.category.toLowerCase().includes(q));
            renderProducts(filtered);
        }

        document.getElementById('searchBtn').addEventListener('click', () => filterProducts(searchInput.value));
        searchInput.addEventListener('keydown', (e) => { if (e.key === 'Enter') filterProducts(e.target.value); });

        const mobileToggle = document.getElementById('mobileToggle');
        const mobileMenu = document.getElementById('mobileMenu');
        mobileToggle.addEventListener('click', () => {
            mobileMenu.style.display = (mobileMenu.style.display === 'none' || !mobileMenu.style.display) ? 'block' : 'none';
        });

        const catMenuBtn = document.getElementById('catMenuBtn');
        catMenuBtn && catMenuBtn.addEventListener('click', (e) => {
            e.preventDefault();
            window.scrollTo({ top: document.getElementById('cat-title').offsetTop - 80, behavior: 'smooth' });
        });

        document.getElementById('newsletterForm').addEventListener('submit', (e) => {
            e.preventDefault();
            const email = document.getElementById('newsletterEmail').value.trim();
            const msg = document.getElementById('newsletterMsg');
            if (!email || !email.includes('@')) {
                msg.style.display = 'block';
                msg.textContent = 'Please enter a valid email address.';
                msg.style.color = '#F2A93B';
                return;
            }
            msg.style.display = 'block';
            msg.style.color = '#A9C2BD';
            msg.textContent = 'Thanks — you are subscribed.';
            document.getElementById('newsletterEmail').value = '';
            setTimeout(() => msg.style.display = 'none', 3000);
        });

        (function setupDealTimer() {
            const now = new Date();
            const target = new Date(now.getTime() + (24 * 60 + 36) * 60 * 1000);
            function tick() {
                const diff = target - new Date();
                const days = Math.floor(diff / (24 * 3600 * 1000));
                const hours = Math.floor((diff % (24 * 3600 * 1000)) / (3600 * 1000));
                const mins = Math.floor((diff % (3600 * 1000)) / (60 * 1000));
                const secs = Math.floor((diff % (60 * 1000)) / 1000);
                document.getElementById('dealDays').textContent = days;
                document.getElementById('dealHours').textContent = String(hours).padStart(2, '0');
                document.getElementById('dealMinutes').textContent = String(mins).padStart(2, '0');
                document.getElementById('dealSeconds').textContent = String(secs).padStart(2, '0');
                if (diff <= 0) clearInterval(timer);
            }
            tick();
            const timer = setInterval(tick, 1000);
        })();

        document.getElementById('shopNow').addEventListener('click', () => window.scrollTo({ top: document.getElementById('prod-title').offsetTop - 80, behavior: 'smooth' }));
        document.getElementById('exploreDeals').addEventListener('click', () => window.location.hash = '#deals');
        document.getElementById('buyDeal').addEventListener('click', () => { cartCount += 1; updateCartCount(); alert('Deal added to cart (demo).'); });

        (function init() {
            renderCategories();
            renderProducts(PRODUCTS);
            updateCartCount();
            document.getElementById('year').textContent = new Date().getFullYear();
        })();
    </script>
</body>

</html>
