<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#f7f7ff">
  <meta name="description" content="Discover thoughtful essentials, everyday favourites and little luxuries at NexusShop.">
  <title>NexusShop — Thoughtful finds for everyday living</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Manrope:wght@500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
  <style>
    :root {
      color-scheme: light;
      --ink: #19213d;
      --muted: #737b96;
      --paper: #f7f7ff;
      --surface: #ffffff;
      --line: #e7e7f3;
      --brand: #6858e8;
      --brand-dark: #5041cb;
      --accent: #ffca58;
      --green: #c9f4e7;
      --coral: #ff796f;
      --sky: #8bd4ff;
      --pink: #ffb8d2;
      --shadow: 0 18px 48px rgba(48, 43, 105, .12);
      --max: 1280px;
    }

    * { box-sizing: border-box; }
    html { scroll-behavior: smooth; scroll-padding-top: 100px; }
    body {
      margin: 0;
      background: var(--paper);
      color: var(--ink);
      font-family: "DM Sans", sans-serif;
      line-height: 1.55;
      -webkit-font-smoothing: antialiased;
    }
    button, input, select { font: inherit; }
    button, a { -webkit-tap-highlight-color: transparent; }
    button { cursor: pointer; }
    a { color: inherit; text-decoration: none; }
    img { display: block; max-width: 100%; }
    .container { width: min(var(--max), calc(100% - 56px)); margin: 0 auto; }

    .announcement {
      min-height: 34px;
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 8px;
      padding: 7px 16px;
      background: var(--ink);
      color: #f8f6f0;
      text-align: center;
      font-size: 10px;
      font-weight: 600;
      letter-spacing: .11em;
      text-transform: uppercase;
    }
    .announcement strong { color: var(--accent); }

    .site-header {
      position: sticky;
      top: 0;
      z-index: 30;
      background: rgba(246, 243, 237, .93);
      border-bottom: 1px solid rgba(32, 34, 31, .08);
      backdrop-filter: blur(18px);
    }
    .header-row {
      min-height: 82px;
      display: grid;
      grid-template-columns: 1fr auto 1fr;
      align-items: center;
      gap: 28px;
    }
    .brand {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      width: fit-content;
      font: 800 23px Manrope, sans-serif;
      letter-spacing: -1.2px;
      white-space: nowrap;
    }
    .brand-mark {
      width: 36px;
      height: 36px;
      display: grid;
      place-items: center;
      border-radius: 12px;
      background: var(--brand);
      color: #fff;
      font-size: 15px;
    }
    .brand em { color: var(--brand); font-style: normal; }
    .main-nav { display: flex; align-items: center; gap: 27px; }
    .main-nav a {
      color: #62685f;
      font-size: 11px;
      font-weight: 700;
      transition: color .2s ease;
    }
    .main-nav a:hover, .main-nav a:focus-visible { color: var(--brand); }
    .header-actions { display: flex; align-items: center; justify-content: flex-end; gap: 8px; }
    .search-box {
      width: 205px;
      height: 42px;
      display: flex;
      align-items: center;
      gap: 9px;
      padding: 0 14px;
      border: 1px solid var(--line);
      border-radius: 30px;
      background: var(--surface);
      color: #92968e;
    }
    .search-box input { width: 100%; min-width: 0; border: 0; outline: 0; background: transparent; color: var(--ink); font-size: 10px; }
    .search-box input::placeholder { color: #92968e; }
    .icon-btn {
      width: 42px;
      height: 42px;
      display: grid;
      place-items: center;
      position: relative;
      border: 1px solid var(--line);
      border-radius: 50%;
      background: var(--surface);
      color: var(--ink);
      transition: .2s ease;
    }
    .icon-btn:hover { border-color: var(--ink); background: var(--ink); color: white; }
    .count {
      position: absolute;
      top: -4px;
      right: -4px;
      min-width: 18px;
      height: 18px;
      display: grid;
      place-items: center;
      padding: 0 4px;
      border: 2px solid var(--paper);
      border-radius: 20px;
      background: var(--brand);
      color: white;
      font-size: 9px;
      font-weight: 800;
    }
    .menu-toggle { display: none; }
    .mobile-nav { display: none; }

    .hero-section { padding: 28px 0 0; }
    .hero {
      min-height: 535px;
      display: grid;
      grid-template-columns: .92fr 1.08fr;
      overflow: hidden;
      border-radius: 30px;
      background: linear-gradient(135deg, #e4e0ff 0%, #e4f8f3 55%, #fff0e8 100%);
    }
    .hero-copy {
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      justify-content: center;
      padding: 66px clamp(30px, 6vw, 82px);
    }
    .eyebrow, .kicker {
      color: var(--brand);
      font-size: 9px;
      font-weight: 800;
      letter-spacing: .18em;
      text-transform: uppercase;
    }
    .hero h1 {
      max-width: 560px;
      margin: 18px 0 16px;
      font: 800 clamp(42px, 5.3vw, 72px)/1.02 Manrope, sans-serif;
      letter-spacing: -4px;
    }
    .hero h1 span { color: var(--brand); }
    .hero-copy p { max-width: 390px; margin: 0 0 25px; color: #686d64; font-size: 13px; line-height: 1.9; }
    .btn {
      min-height: 46px;
      display: inline-flex;
      justify-content: center;
      align-items: center;
      gap: 11px;
      padding: 0 22px;
      border: 0;
      border-radius: 28px;
      font-size: 10px;
      font-weight: 800;
      transition: transform .2s ease, background .2s ease;
    }
    .btn:hover { transform: translateY(-2px); }
    .primary { background: var(--brand); color: #fff; }
    .primary:hover { background: var(--brand-dark); }
    .hero-footnote { margin-top: 28px; color: #777d73; font-size: 9px; }
    .hero-footnote strong { color: var(--ink); }
    .hero-visual { min-height: 535px; position: relative; background: #d9d4ff; }
    .hero-visual > img { width: 100%; height: 100%; position: absolute; inset: 0; object-fit: cover; }
    .hero-visual::after { content: ""; position: absolute; inset: 0; background: linear-gradient(90deg, rgba(20,25,21,.05), rgba(20,25,21,.02) 65%, rgba(20,25,21,.13)); pointer-events: none; }
    .floating-note {
      position: absolute;
      z-index: 2;
      right: 24px;
      bottom: 24px;
      width: 190px;
      padding: 15px 17px;
      border: 1px solid rgba(255,255,255,.6);
      border-radius: 15px;
      background: rgba(255,254,250,.91);
      box-shadow: var(--shadow);
      backdrop-filter: blur(10px);
    }
    .floating-note small { color: var(--brand); font-size: 8px; font-weight: 800; letter-spacing: .13em; text-transform: uppercase; }
    .floating-note strong { display: block; margin-top: 4px; font: 800 16px Manrope, sans-serif; }
    .floating-note span { color: var(--muted); font-size: 9px; }

    .trust-strip {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      margin: 20px 0 6px;
      padding: 17px 0;
      border-top: 1px solid var(--line);
      border-bottom: 1px solid var(--line);
    }
    .trust-item { display: flex; align-items: center; justify-content: center; gap: 11px; padding: 4px 12px; border-right: 1px solid var(--line); }
    .trust-item:last-child { border-right: 0; }
    .trust-item i { color: var(--brand); font-size: 17px; }
    .trust-item strong { display: block; font-size: 10px; }
    .trust-item small { display: block; color: var(--muted); font-size: 8px; }

    .section { padding: 65px 0; }
    .section-head { display: flex; justify-content: space-between; align-items: end; gap: 20px; margin-bottom: 25px; }
    .section h2 { margin: 7px 0 0; font: 800 clamp(25px, 3vw, 36px)/1.15 Manrope, sans-serif; letter-spacing: -1.5px; }
    .sub { margin: 8px 0 0; color: var(--muted); font-size: 11px; }
    .text-link { color: var(--brand); font-size: 10px; font-weight: 800; white-space: nowrap; }
    .text-link:hover { color: var(--brand-dark); }

    .category-grid { display: grid; grid-template-columns: repeat(6, 1fr); gap: 12px; }
    .category-card {
      min-height: 145px;
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      justify-content: space-between;
      padding: 17px;
      border: 1px solid var(--line);
      border-radius: 17px;
      background: var(--surface);
      text-align: left;
      transition: transform .2s ease, box-shadow .2s ease, border-color .2s ease;
    }
    .category-card:hover { transform: translateY(-4px); border-color: #d8a18e; box-shadow: var(--shadow); }
    .category-icon { width: 43px; height: 43px; display: grid; place-items: center; border-radius: 14px; background: #f5ebe5; color: var(--brand); font-size: 17px; }
    .category-card strong { font-size: 11px; }
    .category-card small { display: block; margin-top: 2px; color: var(--muted); font-size: 8px; }

    .shop-section { padding-top: 48px; }
    .shop-layout { display: grid; grid-template-columns: 218px minmax(0, 1fr); gap: 25px; align-items: start; }
    .filter-panel { position: sticky; top: 108px; padding: 19px; border: 1px solid var(--line); border-radius: 17px; background: var(--surface); }
    .filter-panel h3 { margin: 0 0 15px; font: 800 14px Manrope, sans-serif; }
    .filter-label { display: block; margin: 19px 0 9px; color: var(--muted); font-size: 8px; font-weight: 800; letter-spacing: .13em; text-transform: uppercase; }
    .filter-list { display: grid; gap: 4px; }
    .filter-option {
      width: 100%;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 9px 10px;
      border: 0;
      border-radius: 8px;
      background: transparent;
      color: #697067;
      text-align: left;
      font-size: 10px;
      font-weight: 600;
    }
    .filter-option:hover, .filter-option.active { background: #f6eee8; color: var(--brand); }
    .filter-option small { color: #a5a99f; font-size: 8px; }
    .filter-divider { height: 1px; margin: 16px 0; background: var(--line); }
    .filter-note { padding: 12px; border-radius: 10px; background: #f3f1e9; color: #75796f; font-size: 9px; line-height: 1.7; }
    .filter-note i { margin-right: 5px; color: var(--brand); }
    .shop-main { min-width: 0; }
    .shop-heading { display: flex; justify-content: space-between; align-items: end; gap: 14px; margin-bottom: 17px; }
    .shop-heading h2 { margin: 0; font: 800 24px Manrope, sans-serif; letter-spacing: -1px; }
    .shop-heading p { margin: 4px 0 0; color: var(--muted); font-size: 9px; }
    .shop-controls { display: flex; align-items: center; gap: 8px; }
    .mobile-filter-select { display: none; }
    .sort-select { min-height: 37px; padding: 0 12px; border: 1px solid var(--line); border-radius: 20px; outline: 0; background: var(--surface); color: var(--ink); font-size: 9px; }
    .active-filters { display: flex; flex-wrap: wrap; gap: 6px; margin: 0 0 17px; }
    .filter-chip { padding: 7px 12px; border: 1px solid var(--line); border-radius: 20px; background: transparent; color: #70766d; font-size: 9px; font-weight: 700; }
    .filter-chip.active, .filter-chip:hover { border-color: var(--ink); background: var(--ink); color: white; }
    .products-grid { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 15px; }
    .product-card { min-width: 0; overflow: hidden; border: 1px solid var(--line); border-radius: 16px; background: var(--surface); transition: transform .22s ease, box-shadow .22s ease; }
    .product-card:hover { transform: translateY(-4px); box-shadow: var(--shadow); }
    .product-image { height: 235px; position: relative; overflow: hidden; background: #efede6; }
    .product-image img { width: 100%; height: 100%; object-fit: cover; transition: transform .45s ease; }
    .product-card:hover .product-image img { transform: scale(1.06); }
    .product-tag { position: absolute; top: 11px; left: 11px; padding: 5px 8px; border-radius: 20px; background: #fffefa; color: var(--ink); font-size: 7px; font-weight: 800; letter-spacing: .06em; }
    .product-tag.sale { background: var(--brand); color: white; }
    .wish-btn { width: 32px; height: 32px; position: absolute; top: 10px; right: 10px; display: grid; place-items: center; border: 0; border-radius: 50%; background: rgba(255,254,250,.94); color: #555b52; }
    .wish-btn.on { color: var(--brand); }
    .product-info { padding: 13px; }
    .product-category { color: #999d94; font-size: 7px; font-weight: 800; letter-spacing: .14em; text-transform: uppercase; }
    .product-name { overflow: hidden; margin: 5px 0 4px; font-size: 11px; font-weight: 700; text-overflow: ellipsis; white-space: nowrap; }
    .rating { color: #d99d42; font-size: 9px; }
    .rating span { margin-left: 4px; color: #9a9e95; font-size: 8px; }
    .price-row { display: flex; align-items: center; gap: 7px; margin-top: 8px; }
    .price { font: 800 15px Manrope, sans-serif; }
    .old-price { color: #a8aca3; font-size: 9px; text-decoration: line-through; }
    .add-btn { width: 100%; min-height: 35px; margin-top: 11px; border: 1px solid var(--line); border-radius: 8px; background: #f7f5ef; color: var(--ink); font-size: 8px; font-weight: 800; transition: .2s ease; }
    .add-btn:hover { border-color: var(--ink); background: var(--ink); color: white; }
    .empty-state { grid-column: 1 / -1; padding: 50px 20px; border: 1px dashed var(--line); border-radius: 15px; background: var(--surface); color: var(--muted); text-align: center; font-size: 11px; }

    .editorial-grid { display: grid; grid-template-columns: 1.08fr .92fr; gap: 15px; }
    .editorial-card { height: 315px; position: relative; overflow: hidden; border-radius: 20px; background: #d8d5cc; }
    .editorial-card img { width: 100%; height: 100%; object-fit: cover; transition: transform .5s ease; }
    .editorial-card:hover img { transform: scale(1.05); }
    .editorial-card::after { content: ""; position: absolute; inset: 0; background: linear-gradient(0deg, rgba(14,21,17,.72), transparent 68%); }
    .editorial-copy { position: absolute; z-index: 1; bottom: 25px; left: 27px; color: white; }
    .editorial-copy small { color: #f0c88f; font-size: 8px; font-weight: 800; letter-spacing: .16em; }
    .editorial-copy h3 { margin: 6px 0; font: 800 26px Manrope, sans-serif; letter-spacing: -.8px; }
    .editorial-copy span { font-size: 9px; font-weight: 700; }

    .deal-banner { min-height: 355px; display: grid; grid-template-columns: 1fr 1fr; overflow: hidden; border-radius: 23px; background: #e2e9df; }
    .deal-copy { display: flex; flex-direction: column; align-items: flex-start; justify-content: center; padding: 42px clamp(26px, 5vw, 65px); }
    .deal-copy h2 { margin: 12px 0; font: 800 clamp(29px, 4vw, 43px)/1.08 Manrope, sans-serif; letter-spacing: -2px; }
    .deal-copy p { max-width: 350px; margin: 0; color: #687067; font-size: 10px; line-height: 1.8; }
    .deal-price { margin: 13px 0 8px; font: 800 22px Manrope, sans-serif; }
    .deal-price del { margin-left: 5px; color: #909a8e; font: 500 11px "DM Sans", sans-serif; }
    .countdown { display: flex; gap: 7px; margin: 8px 0 18px; }
    .time-box { min-width: 48px; padding: 7px 8px; border-radius: 8px; background: rgba(255,255,255,.76); text-align: center; }
    .time-box b { display: block; font: 800 15px Manrope, sans-serif; }
    .time-box small { color: var(--muted); font-size: 6px; letter-spacing: .09em; text-transform: uppercase; }
    .deal-photo { min-height: 355px; }
    .deal-photo img { width: 100%; height: 100%; object-fit: cover; }

    .review-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 13px; }
    .review-card { padding: 22px; border: 1px solid var(--line); border-radius: 16px; background: var(--surface); }
    .stars { color: #d99d42; font-size: 10px; letter-spacing: 2px; }
    .review-card blockquote { margin: 13px 0 17px; color: #62685f; font-size: 10px; line-height: 1.9; }
    .reviewer { font-size: 9px; font-weight: 800; }
    .reviewer small { display: block; color: var(--muted); font-size: 8px; font-weight: 400; }

    .newsletter {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 28px;
      padding: 39px clamp(22px, 5vw, 60px);
      border-radius: 21px;
      background: var(--ink);
      color: white;
    }
    .newsletter h2 { margin: 7px 0 5px; font: 800 27px Manrope, sans-serif; letter-spacing: -1px; }
    .newsletter p { margin: 0; color: #b4b9b0; font-size: 9px; }
    .newsletter-form-wrap { width: min(430px, 100%); }
    .newsletter-form { display: flex; gap: 7px; }
    .newsletter-form input { min-width: 0; flex: 1; height: 43px; padding: 0 15px; border: 1px solid #454a43; border-radius: 25px; outline: 0; background: #2a2e29; color: white; font-size: 9px; }
    .newsletter-form input::placeholder { color: #a6aca2; }
    .newsletter-form .btn { min-height: 43px; white-space: nowrap; }
    .form-message { min-height: 14px; margin: 6px 0 0 12px; color: #a9dfbb; font-size: 9px; }

    footer { padding: 55px 0 22px; }
    .footer-grid { display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 28px; padding-bottom: 30px; }
    .footer-about p { max-width: 280px; color: var(--muted); font-size: 9px; line-height: 1.9; }
    .footer-col strong { font-size: 9px; }
    .footer-col a { display: block; margin: 10px 0; color: var(--muted); font-size: 9px; }
    .footer-col a:hover { color: var(--brand); }
    .footer-bottom { display: flex; justify-content: space-between; gap: 15px; padding-top: 15px; border-top: 1px solid var(--line); color: #999e95; font-size: 8px; }
    .toast { position: fixed; right: 20px; bottom: 20px; z-index: 60; padding: 13px 17px; border-radius: 11px; background: var(--ink); color: white; box-shadow: var(--shadow); font-size: 10px; opacity: 0; pointer-events: none; transform: translateY(10px); transition: .2s ease; }
    .toast.show { opacity: 1; transform: translateY(0); }

    html[data-theme="dark"] {
      color-scheme: dark;
      --ink: #f2f1ff;
      --muted: #a8acc8;
      --paper: #111426;
      --surface: #1b2039;
      --line: #303653;
      --brand: #a69aff;
      --brand-dark: #8b7cf2;
      --accent: #ffd36f;
      --coral: #ff8c83;
      --sky: #8bd4ff;
      --pink: #ffb8d2;
      --shadow: 0 18px 50px rgba(0,0,0,.30);
    }
    html[data-theme="dark"] body { background: var(--paper); color: var(--ink); }
    html[data-theme="dark"] .site-header { background: rgba(18,23,19,.93); border-color: #ffffff12; }
    html[data-theme="dark"] .main-nav a, html[data-theme="dark"] .filter-option { color: #bdc4b9; }
    html[data-theme="dark"] .search-box, html[data-theme="dark"] .icon-btn, html[data-theme="dark"] .filter-panel,
    html[data-theme="dark"] .category-card, html[data-theme="dark"] .product-card, html[data-theme="dark"] .review-card,
    html[data-theme="dark"] .sort-select { background: var(--surface); border-color: var(--line); color: var(--ink); }
    html[data-theme="dark"] .search-box input { color: var(--ink); }
    html[data-theme="dark"] .trust-strip, html[data-theme="dark"] .trust-item { border-color: var(--line); }
    html[data-theme="dark"] .category-icon { background: #342a27; color: var(--brand); }
    html[data-theme="dark"] .filter-option:hover, html[data-theme="dark"] .filter-option.active { background: #352923; color: var(--brand); }
    html[data-theme="dark"] .filter-note { background: #252e27; color: #b5beb2; }
    html[data-theme="dark"] .filter-chip { border-color: var(--line); color: #c0c8bd; }
    html[data-theme="dark"] .filter-chip.active, html[data-theme="dark"] .filter-chip:hover { background: var(--brand); color: #171a16; }
    html[data-theme="dark"] .product-image { background: #252d27; }
    html[data-theme="dark"] .product-tag { background: #272f29; color: #f4f4ef; }
    html[data-theme="dark"] .product-tag.sale { background: var(--brand); color: #171a16; }
    html[data-theme="dark"] .wish-btn { background: #202a23; color: #e8ece5; }
    html[data-theme="dark"] .add-btn { background: #29332c; border-color: #3b473e; color: var(--ink); }
    html[data-theme="dark"] .add-btn:hover { background: var(--brand); color: #171a16; }
    html[data-theme="dark"] .deal-banner { background: #253129; }
    html[data-theme="dark"] .deal-copy p { color: #c0c9bf; }
    html[data-theme="dark"] .time-box { background: #37443a; }
    html[data-theme="dark"] .newsletter { background: #080b09; }
    html[data-theme="dark"] .footer-bottom { border-color: var(--line); }
    html[data-theme="dark"] .mobile-nav { background: #1b221d; border-color: var(--line); }
    html[data-theme="dark"] .mobile-nav a { color: var(--ink); }
    html[data-theme="dark"] .toast { background: #f0f2ed; color: #171a16; }

    @media (max-width: 1080px) {
      .header-row { gap: 16px; }
      .main-nav { gap: 16px; }
      .search-box { width: 165px; }
      .hero { min-height: 470px; }
      .hero-visual { min-height: 470px; }
      .category-grid { grid-template-columns: repeat(3, 1fr); }
      .products-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
      .product-image { height: 245px; }
    }
    @media (max-width: 760px) {
      .container { width: calc(100% - 32px); }
      .header-row { min-height: 68px; display: flex; justify-content: space-between; gap: 10px; }
      .brand { font-size: 20px; }
      .brand-mark { width: 33px; height: 33px; }
      .main-nav { display: none; }
      .menu-toggle { display: grid; width: 37px; height: 37px; flex: 0 0 37px; }
      .header-actions { gap: 5px; }
      .search-box { position: absolute; top: 15px; right: 131px; z-index: 4; width: 38px; height: 38px; justify-content: center; padding: 0; border-radius: 50%; transition: width .2s ease; }
      .search-box input { display: none; }
      .search-box.expanded { width: min(170px, calc(100vw - 230px)); justify-content: flex-start; padding: 0 12px; border-radius: 22px; box-shadow: var(--shadow); }
      .search-box.expanded input { display: block; }
      .icon-btn { width: 37px; height: 37px; }
      .mobile-nav { position: absolute; top: 68px; left: 0; right: 0; padding: 9px 17px 14px; border-bottom: 1px solid var(--line); background: var(--surface); box-shadow: var(--shadow); }
      .mobile-nav.open { display: grid; gap: 2px; }
      .mobile-nav a { padding: 10px; border-radius: 7px; color: #5f665d; font-size: 11px; font-weight: 700; }
      .mobile-nav a:hover { background: #f5eee8; color: var(--brand); }
      .hero-section { padding-top: 15px; }
      .hero { min-height: 0; grid-template-columns: 1fr; border-radius: 21px; }
      .hero-copy { min-height: 365px; padding: 39px 26px 30px; }
      .hero h1 { max-width: 480px; margin: 14px 0; font-size: clamp(43px, 11vw, 58px); letter-spacing: -2.7px; }
      .hero-copy p { max-width: 390px; font-size: 11px; }
      .hero-footnote { margin-top: 19px; }
      .hero-visual { min-height: 270px; }
      .floating-note { right: 13px; bottom: 13px; width: 160px; padding: 11px 13px; }
      .floating-note strong { font-size: 14px; }
      .trust-strip { grid-template-columns: repeat(2, 1fr); margin-top: 14px; padding: 9px 0; }
      .trust-item { justify-content: flex-start; padding: 9px 10px; }
      .trust-item:nth-child(2) { border-right: 0; }
      .trust-item:nth-child(-n+2) { border-bottom: 1px solid var(--line); }
      .section { padding: 43px 0; }
      .section-head { align-items: flex-start; margin-bottom: 19px; }
      .section h2 { font-size: 27px; }
      .category-grid { grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 8px; }
      .category-card { min-height: 125px; padding: 12px; }
      .category-icon { width: 37px; height: 37px; font-size: 15px; }
      .category-card strong { font-size: 10px; }
      .category-card small { font-size: 7px; }
      .shop-section { padding-top: 28px; }
      .shop-layout { grid-template-columns: 1fr; gap: 13px; }
      .filter-panel { position: static; padding: 12px; }
      .filter-panel h3, .filter-panel .filter-label, .filter-panel .filter-divider, .filter-panel .filter-note { display: none; }
      .filter-list { display: flex; overflow-x: auto; gap: 5px; scrollbar-width: none; }
      .filter-list::-webkit-scrollbar { display: none; }
      .filter-option { width: auto; flex: 0 0 auto; padding: 8px 12px; border: 1px solid var(--line); border-radius: 20px; white-space: nowrap; }
      .filter-option small { display: none; }
      .shop-heading { align-items: flex-start; }
      .shop-heading h2 { font-size: 21px; }
      .sort-select { min-height: 34px; max-width: 132px; font-size: 8px; }
      .products-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 9px; }
      .product-image { height: clamp(150px, 45vw, 220px); }
      .product-info { padding: 10px; }
      .product-name { font-size: 9px; }
      .price { font-size: 13px; }
      .add-btn { min-height: 33px; margin-top: 9px; font-size: 7px; }
      .editorial-grid { grid-template-columns: 1fr; gap: 10px; }
      .editorial-card { height: 235px; }
      .editorial-copy { left: 20px; bottom: 19px; }
      .editorial-copy h3 { font-size: 23px; }
      .deal-banner { grid-template-columns: 1fr; }
      .deal-photo { min-height: 235px; order: -1; }
      .deal-copy { padding: 28px 23px; }
      .deal-copy h2 { font-size: 35px; }
      .review-grid { grid-template-columns: 1fr; }
      .review-card { padding: 19px; }
      .newsletter { display: block; padding: 29px 21px; }
      .newsletter h2 { font-size: 24px; }
      .newsletter-form-wrap { margin-top: 18px; }
      .newsletter-form { flex-direction: column; }
      .newsletter-form .btn { width: 100%; }
      .footer-grid { grid-template-columns: 1fr 1fr; gap: 21px; }
      .footer-about { grid-column: 1 / -1; }
      .footer-bottom { flex-direction: column; }
    }
    @media (max-width: 390px) {
      .container { width: calc(100% - 26px); }
      .brand { gap: 7px; font-size: 18px; }
      .header-actions { gap: 4px; }
      .icon-btn, .search-box { width: 34px; height: 34px; }
      .menu-toggle { width: 34px; height: 34px; flex-basis: 34px; }
      .category-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
      .shop-heading { flex-direction: column; }
      .shop-controls { width: 100%; justify-content: flex-end; }
      .footer-grid { gap: 17px; }
    }
    @media (prefers-reduced-motion: reduce) {
      *, *::before, *::after { scroll-behavior: auto !important; transition-duration: .01ms !important; animation-duration: .01ms !important; }
    }


    /* ── NexusShop color + layout refresh ───────────────────────────── */
    body { background-image: radial-gradient(circle at 8% 18%, rgba(196, 185, 255, .16), transparent 25%), radial-gradient(circle at 92% 44%, rgba(146, 225, 215, .13), transparent 25%); }
    .announcement { background: linear-gradient(90deg, #25235f, #6552dc 48%, #9b55c8); letter-spacing: .14em; }
    .announcement strong { color: #ffdb79; }
    .site-header { background: rgba(247,247,255,.91); border-bottom-color: rgba(104,88,232,.12); }
    .brand-mark { border-radius: 13px; background: linear-gradient(145deg, #7564f0, #ff7d87); box-shadow: 0 7px 18px rgba(104,88,232,.24); }
    .main-nav { padding: 10px 17px; border: 1px solid rgba(104,88,232,.10); border-radius: 30px; background: rgba(255,255,255,.62); }
    .main-nav a { color: #59617e; }
    .search-box, .icon-btn { border-color: #e5e3f4; box-shadow: 0 5px 18px rgba(49,43,110,.04); }
    .icon-btn:hover { border-color: var(--brand); background: var(--brand); }
    .hero { position: relative; isolation: isolate; min-height: 560px; border: 1px solid rgba(104,88,232,.10); border-radius: 34px; background: linear-gradient(130deg, #e7e4ff 0%, #def7f0 58%, #fff0e7 100%); box-shadow: 0 22px 65px rgba(69,61,153,.11); }
    .hero::before, .hero::after { content: ""; position: absolute; z-index: -1; border-radius: 50%; pointer-events: none; }
    .hero::before { width: 260px; height: 260px; top: -145px; left: 38%; background: rgba(255,255,255,.44); }
    .hero::after { width: 190px; height: 190px; bottom: -120px; left: 42%; background: rgba(255,187,210,.32); }
    .hero-copy { position: relative; z-index: 2; padding-left: clamp(34px, 6vw, 84px); }
    .eyebrow, .kicker { display: inline-flex; align-items: center; gap: 7px; color: #6553dd; }
    .eyebrow::before { content: "✦"; color: #ff796f; font-size: 14px; }
    .hero h1 { letter-spacing: -4.7px; }
    .hero h1 span { color: #6956e8; background: linear-gradient(90deg, #6554df, #ec6f9e); -webkit-background-clip: text; background-clip: text; -webkit-text-fill-color: transparent; }
    .hero-copy p { color: #626b87; }
    .primary { background: linear-gradient(110deg, #6555e5, #8c59df); box-shadow: 0 10px 22px rgba(104,88,232,.22); }
    .primary:hover { background: linear-gradient(110deg, #5141cb, #7844cd); }
    .hero-visual { min-height: 560px; margin: 13px 13px 13px 0; overflow: hidden; border-radius: 26px; background: #c9c2ff; }
    .hero-visual > img { border-radius: inherit; }
    .hero-visual::after { background: linear-gradient(90deg, rgba(34,28,90,.03), rgba(34,28,90,.02) 55%, rgba(34,28,90,.17)); }
    .floating-note { right: 22px; bottom: 22px; border: 1px solid rgba(255,255,255,.72); border-radius: 18px; background: rgba(255,255,255,.91); }
    .floating-note small { color: #6956e8; }
    .hero-sticker { position: absolute; z-index: 3; top: 34px; left: 30px; width: 92px; height: 92px; display: grid; align-content: center; justify-items: center; gap: 3px; border: 5px solid rgba(255,255,255,.65); border-radius: 50%; background: #ffcc5c; color: #35285c; text-align: center; transform: rotate(-10deg); box-shadow: 0 12px 28px rgba(30,26,70,.16); }
    .hero-sticker i { font-size: 17px; }
    .hero-sticker span { font-size: 8px; font-weight: 900; line-height: 1.25; text-transform: uppercase; }
    .trust-strip { margin-top: 23px; padding: 17px 10px; border: 1px solid #e9e7f5; border-radius: 18px; background: rgba(255,255,255,.74); box-shadow: 0 8px 26px rgba(49,43,110,.04); }
    .trust-item { border-color: #eeedf7; }
    .trust-item i { width: 37px; height: 37px; display: grid; place-items: center; border-radius: 12px; background: #f0edff; color: #6d5be8; }
    .trust-item:nth-child(2) i { background: #e4f8f1; color: #299b7b; }
    .trust-item:nth-child(3) i { background: #fff1d8; color: #d18a23; }
    .trust-item:nth-child(4) i { background: #ffe9ef; color: #df648b; }
    .section { padding: 72px 0; }
    .section-head { margin-bottom: 29px; }
    .section h2 { letter-spacing: -1.8px; }
    .kicker { padding: 6px 10px; border-radius: 30px; background: #efedff; font-size: 8px; letter-spacing: .14em; }
    .text-link { color: #6454df; }
    .category-grid { gap: 14px; }
    .category-card { min-height: 158px; border: 1px solid transparent; border-radius: 20px; box-shadow: 0 8px 24px rgba(49,43,110,.045); }
    .category-card:hover { transform: translateY(-6px); border-color: rgba(104,88,232,.22); box-shadow: 0 15px 32px rgba(49,43,110,.12); }
    .category-card:nth-child(1) { background: #fff0f1; }
    .category-card:nth-child(2) { background: #eaf4ff; }
    .category-card:nth-child(3) { background: #f2edff; }
    .category-card:nth-child(4) { background: #e7f8f0; }
    .category-card:nth-child(5) { background: #fff4df; }
    .category-card:nth-child(6) { background: #ffedf5; }
    .category-icon { width: 48px; height: 48px; border-radius: 16px; background: rgba(255,255,255,.72); color: #6858e8; }
    .category-card:nth-child(1) .category-icon { color: #e66c83; }
    .category-card:nth-child(2) .category-icon { color: #3d8dc9; }
    .category-card:nth-child(3) .category-icon { color: #8a63d9; }
    .category-card:nth-child(4) .category-icon { color: #299b7b; }
    .category-card:nth-child(5) .category-icon { color: #c48b28; }
    .category-card:nth-child(6) .category-icon { color: #d95c92; }
    .category-card strong { font-size: 12px; }
    .mood-section { position: relative; overflow: hidden; background: linear-gradient(135deg, #f0efff 0%, #f4fbff 52%, #f0fbf5 100%); }
    .mood-section::before { content: ""; position: absolute; width: 300px; height: 300px; top: -180px; right: 4%; border-radius: 50%; background: rgba(255,255,255,.65); }
    .mood-section .container { position: relative; }
    .mood-grid { display: grid; grid-template-columns: 1.15fr 1fr 1fr; grid-template-rows: repeat(2, 205px); gap: 14px; }
    .mood-card { position: relative; isolation: isolate; overflow: hidden; min-height: 190px; border-radius: 22px; background: #d9d6f9; color: #fff; box-shadow: 0 13px 30px rgba(48,43,105,.10); }
    .mood-card img { position: absolute; z-index: -2; inset: 0; width: 100%; height: 100%; object-fit: cover; transition: transform .5s ease; }
    .mood-card::after { content: ""; position: absolute; z-index: -1; inset: 0; background: linear-gradient(180deg, rgba(21,22,52,.04) 5%, rgba(21,22,52,.78) 100%); }
    .mood-card:hover img { transform: scale(1.06); }
    .mood-card > div { position: absolute; left: 22px; right: 18px; bottom: 20px; }
    .mood-card h3 { margin: 0 0 8px; font: 800 25px/1.06 Manrope, sans-serif; letter-spacing: -1px; }
    .mood-card div span { font-size: 9px; font-weight: 800; }
    .mood-tag { position: absolute; top: 16px; left: 17px; padding: 6px 9px; border: 1px solid rgba(255,255,255,.32); border-radius: 20px; background: rgba(255,255,255,.16); color: #fff; font-size: 7px; font-weight: 800; letter-spacing: .13em; backdrop-filter: blur(10px); }
    .mood-fashion { grid-row: 1 / span 2; }
    .mood-fashion h3 { font-size: 34px; }
    .mood-gifts { grid-column: 2 / span 2; }
    .shop-section { padding-top: 63px; background: linear-gradient(180deg, rgba(239,237,255,.65), rgba(247,247,255,0) 28%); }
    .shop-layout { grid-template-columns: 220px minmax(0,1fr); gap: 24px; }
    .filter-panel { top: 105px; border: 1px solid #e7e5f5; border-radius: 20px; box-shadow: 0 12px 30px rgba(49,43,110,.055); }
    .filter-panel h3 { font-size: 15px; }
    .filter-option { border-radius: 10px; }
    .filter-option:hover, .filter-option.active { background: #f0edff; color: #6554df; }
    .filter-note { background: linear-gradient(135deg, #fff1f3, #f0edff); color: #6e6487; }
    .filter-note i { color: #e66c83; }
    .shop-heading h2 { font-size: 26px; }
    .layout-switch { display: flex; gap: 3px; padding: 3px; border: 1px solid var(--line); border-radius: 22px; background: var(--surface); }
    .layout-btn { width: 31px; height: 30px; display: grid; place-items: center; border: 0; border-radius: 50%; background: transparent; color: #8b90a7; font-size: 11px; }
    .layout-btn.active { background: #efedff; color: #6554df; }
    .sort-select { min-height: 38px; border-radius: 12px; }
    .filter-chip { border-radius: 20px; }
    .filter-chip.active, .filter-chip:hover { border-color: #6554df; background: #6554df; }
    .products-grid { grid-template-columns: repeat(3, minmax(0,1fr)); gap: 17px; }
    .product-card { border: 1px solid #ebe9f5; border-radius: 19px; box-shadow: 0 8px 22px rgba(49,43,110,.045); }
    .product-card:hover { box-shadow: 0 17px 34px rgba(49,43,110,.13); }
    .product-image { height: 235px; background: #f0eff9; }
    .product-tag { background: #fff; color: #4e5470; box-shadow: 0 4px 12px rgba(0,0,0,.07); }
    .product-tag.sale { background: #ff786f; }
    .wish-btn { box-shadow: 0 4px 13px rgba(0,0,0,.09); }
    .wish-btn.on { color: #ee6689; }
    .product-info { padding: 15px; }
    .product-category { color: #857eae; }
    .product-name { font-size: 12px; }
    .price { color: #25294d; }
    .add-btn { min-height: 38px; border-color: #e8e5f7; border-radius: 11px; background: #f2f0ff; color: #5e4fd2; }
    .add-btn:hover { border-color: #6554df; background: #6554df; color: #fff; }
    .products-grid.list-view { grid-template-columns: 1fr; gap: 12px; }
    .products-grid.list-view .product-card { display: grid; grid-template-columns: 190px minmax(0,1fr); align-items: stretch; }
    .products-grid.list-view .product-image { height: 190px; }
    .products-grid.list-view .product-info { display: grid; grid-template-columns: 1fr auto; align-content: center; align-items: center; column-gap: 18px; row-gap: 5px; padding: 20px 24px; }
    .products-grid.list-view .product-category, .products-grid.list-view .product-name, .products-grid.list-view .rating { grid-column: 1; }
    .products-grid.list-view .price-row { grid-column: 2; grid-row: 1 / span 2; justify-content: flex-end; margin: 0; }
    .products-grid.list-view .add-btn { grid-column: 2; grid-row: 3 / span 2; width: 150px; justify-self: end; margin: 0; }
    .editorial-grid { grid-template-columns: 1.15fr .85fr; gap: 18px; }
    .editorial-card { height: 335px; border-radius: 23px; box-shadow: 0 15px 35px rgba(49,43,110,.09); }
    .editorial-card:first-child { transform: translateY(10px); }
    .editorial-copy h3 { font-size: 29px; }
    .deal-banner { min-height: 390px; border: 1px solid rgba(239,105,139,.12); border-radius: 27px; background: linear-gradient(125deg, #ffe8ed, #f1eaff 62%, #e4f8f2); box-shadow: 0 18px 44px rgba(49,43,110,.08); }
    .deal-copy p { color: #69718b; }
    .deal-price { color: #28264e; }
    .time-box { border: 1px solid rgba(104,88,232,.08); background: rgba(255,255,255,.82); }
    .time-box b { color: #5f50d6; }
    .deal-photo { min-height: 390px; padding: 12px; }
    .deal-photo img { border-radius: 19px; }
    .review-card { border: 1px solid #eae8f5; border-radius: 19px; box-shadow: 0 8px 22px rgba(49,43,110,.04); }
    .review-card:nth-child(1) { background: linear-gradient(145deg, #fff0f2, #fff); }
    .review-card:nth-child(2) { background: linear-gradient(145deg, #eaf5ff, #fff); }
    .review-card:nth-child(3) { background: linear-gradient(145deg, #edfbf4, #fff); }
    .review-card blockquote { color: #626b86; }
    .newsletter { position: relative; overflow: hidden; border-radius: 27px; background: linear-gradient(110deg, #29245f, #6150d4 58%, #a34eae); box-shadow: 0 20px 45px rgba(72,58,174,.20); }
    .newsletter::after { content: "✦"; position: absolute; top: -44px; right: 31%; color: rgba(255,255,255,.09); font-size: 210px; pointer-events: none; }
    .newsletter .kicker { background: rgba(255,255,255,.13); color: #ffe18e; }
    .newsletter-form input { border-color: rgba(255,255,255,.25); background: rgba(20,19,61,.28); }
    footer { margin-top: 42px; padding-top: 62px; border-top: 1px solid #e8e6f5; background: linear-gradient(180deg, rgba(239,237,255,.45), transparent); }
    .footer-col a:hover { color: #6554df; }
    .toast { border: 1px solid rgba(255,255,255,.13); background: #262257; box-shadow: 0 14px 35px rgba(31,27,86,.24); }

    html[data-theme="dark"] body { background-image: radial-gradient(circle at 8% 18%, rgba(109,91,232,.12), transparent 25%), radial-gradient(circle at 92% 44%, rgba(48,150,132,.10), transparent 25%); }
    html[data-theme="dark"] .site-header { background: rgba(17,20,38,.92); }
    html[data-theme="dark"] .main-nav { border-color: #343858; background: rgba(29,33,59,.8); }
    html[data-theme="dark"] .main-nav a { color: #c4c7df; }
    html[data-theme="dark"] .hero { background: linear-gradient(130deg, #29254d 0%, #1e3c41 58%, #48313e 100%); border-color: #35375b; }
    html[data-theme="dark"] .hero-copy p { color: #c2c6df; }
    html[data-theme="dark"] .hero-footnote { color: #aeb3d0; }
    html[data-theme="dark"] .hero-footnote strong { color: #f4f2ff; }
    html[data-theme="dark"] .hero-visual { background: #302a63; }
    html[data-theme="dark"] .floating-note { background: rgba(27,32,57,.93); border-color: #4a4c70; }
    html[data-theme="dark"] .floating-note span { color: #b5bad3; }
    html[data-theme="dark"] .trust-strip { border-color: var(--line); background: #1b2039; }
    html[data-theme="dark"] .trust-item { border-color: var(--line); }
    html[data-theme="dark"] .mood-section { background: linear-gradient(135deg, #1c2040, #1b2b3a 52%, #1b3534); }
    html[data-theme="dark"] .kicker { background: #29264d; color: #b6aaff; }
    html[data-theme="dark"] .category-card:nth-child(1) { background: #402b42; }
    html[data-theme="dark"] .category-card:nth-child(2) { background: #243c55; }
    html[data-theme="dark"] .category-card:nth-child(3) { background: #342b50; }
    html[data-theme="dark"] .category-card:nth-child(4) { background: #21433e; }
    html[data-theme="dark"] .category-card:nth-child(5) { background: #4a3b29; }
    html[data-theme="dark"] .category-card:nth-child(6) { background: #492b40; }
    html[data-theme="dark"] .category-icon { background: rgba(255,255,255,.09); }
    html[data-theme="dark"] .shop-section { background: linear-gradient(180deg, rgba(46,41,88,.22), transparent 28%); }
    html[data-theme="dark"] .filter-note { background: #302b50; color: #c7c2e2; }
    html[data-theme="dark"] .filter-option:hover, html[data-theme="dark"] .filter-option.active { background: #302b50; color: #c1b7ff; }
    html[data-theme="dark"] .layout-switch { background: var(--surface); border-color: var(--line); }
    html[data-theme="dark"] .layout-btn.active { background: #35305e; color: #c0b5ff; }
    html[data-theme="dark"] .product-card { border-color: #303653; }
    html[data-theme="dark"] .product-image { background: #252b48; }
    html[data-theme="dark"] .product-tag { background: #303653; color: #f2f1ff; }
    html[data-theme="dark"] .price { color: #f2f1ff; }
    html[data-theme="dark"] .add-btn { background: #302c55; border-color: #45406d; color: #c5bbff; }
    html[data-theme="dark"] .add-btn:hover { background: #7667ed; color: #fff; }
    html[data-theme="dark"] .deal-banner { background: linear-gradient(125deg, #412c47, #302b54 62%, #21433f); }
    html[data-theme="dark"] .deal-copy p { color: #c4c7df; }
    html[data-theme="dark"] .deal-price { color: #f5f2ff; }
    html[data-theme="dark"] .time-box { background: #302c55; }
    html[data-theme="dark"] .time-box b { color: #d2caff; }
    html[data-theme="dark"] .review-card:nth-child(1) { background: linear-gradient(145deg, #3d293f, #1b2039); }
    html[data-theme="dark"] .review-card:nth-child(2) { background: linear-gradient(145deg, #223b55, #1b2039); }
    html[data-theme="dark"] .review-card:nth-child(3) { background: linear-gradient(145deg, #204137, #1b2039); }
    html[data-theme="dark"] .review-card blockquote { color: #c4c7df; }
    html[data-theme="dark"] footer { border-color: var(--line); background: linear-gradient(180deg, rgba(46,41,88,.18), transparent); }

    @media (max-width: 1080px) {
      .mood-grid { grid-template-rows: repeat(2, 175px); }
      .products-grid { grid-template-columns: repeat(2, minmax(0,1fr)); }
    }
    @media (max-width: 760px) {
      .hero { border-radius: 23px; }
      .hero-copy { min-height: 380px; padding: 40px 26px 29px; }
      .hero h1 { letter-spacing: -2.8px; }
      .hero-visual { min-height: 285px; margin: 0 10px 10px; border-radius: 17px; }
      .hero-sticker { top: 18px; left: 18px; width: 75px; height: 75px; border-width: 4px; }
      .hero-sticker i { font-size: 14px; }
      .hero-sticker span { font-size: 7px; }
      .trust-strip { padding: 9px; }
      .mood-grid { grid-template-columns: 1fr 1fr; grid-template-rows: 230px 170px 170px; gap: 9px; }
      .mood-fashion { grid-column: 1 / -1; grid-row: auto; }
      .mood-tech, .mood-home { min-height: 170px; }
      .mood-gifts { grid-column: 1 / -1; }
      .mood-card { border-radius: 17px; }
      .mood-card > div { left: 15px; bottom: 15px; }
      .mood-card h3 { font-size: 20px; }
      .mood-fashion h3 { font-size: 27px; }
      .mood-tag { top: 11px; left: 12px; font-size: 6px; }
      .category-card { min-height: 130px; }
      .shop-heading { flex-wrap: wrap; }
      .shop-controls { width: 100%; justify-content: space-between; }
      .products-grid.list-view .product-card { grid-template-columns: 112px minmax(0,1fr); }
      .products-grid.list-view .product-image { height: 100%; min-height: 170px; }
      .products-grid.list-view .product-info { display: block; padding: 12px; }
      .products-grid.list-view .product-name { white-space: normal; }
      .products-grid.list-view .price-row { justify-content: flex-start; margin-top: 7px; }
      .products-grid.list-view .add-btn { width: 100%; margin-top: 9px; }
      .editorial-grid { grid-template-columns: 1fr; }
      .editorial-card:first-child { transform: none; }
      .editorial-card { height: 245px; }
      .deal-photo { min-height: 245px; padding: 9px; }
      .deal-photo img { border-radius: 15px; }
    }
    @media (max-width: 390px) {
      .mood-grid { grid-template-rows: 215px 155px 155px; }
      .mood-card h3 { font-size: 18px; }
      .mood-fashion h3 { font-size: 25px; }
      .products-grid.list-view .product-card { grid-template-columns: 96px minmax(0,1fr); }
      .products-grid.list-view .product-image { min-height: 180px; }
    }

  </style>
</head>
<body>
  <div class="announcement">A LITTLE SOMETHING EXTRA <span>·</span> <strong>FREE SHIPPING</strong> ON YOUR FIRST ORDER</div>

  <header class="site-header">
    <div class="container header-row">
      <button class="icon-btn menu-toggle" id="menuToggle" aria-label="Toggle navigation" aria-expanded="false"><i class="fa-solid fa-bars"></i></button>
      <a class="brand" href="#top" aria-label="NexusShop home"><span class="brand-mark"><i class="fa-solid fa-n"></i></span><span>Nexus<em>Shop.</em></span></a>
      <nav class="main-nav" aria-label="Main navigation">
        <a href="#top">Home</a><a href="#categories">Categories</a><a href="#products">Shop</a><a href="#story">The edit</a><a href="#reviews">Reviews</a>
      </nav>
      <div class="header-actions">
        <label class="search-box" aria-label="Search products"><i class="fa-solid fa-magnifying-glass"></i><input id="searchInput" type="search" placeholder="Search the collection"></label>
        <button class="icon-btn" id="themeToggle" aria-label="Switch to dark theme" title="Switch theme"><i class="fa-solid fa-moon"></i></button>
        <button class="icon-btn" id="wishlistTop" aria-label="View wishlist" title="Wishlist"><i class="fa-regular fa-heart"></i></button>
        <button class="icon-btn" id="cartButton" aria-label="View shopping bag" title="Shopping bag"><i class="fa-solid fa-bag-shopping"></i><span class="count" id="cartCount">0</span></button>
      </div>
    </div>
    <nav class="mobile-nav" id="mobileNav" aria-label="Mobile navigation">
      <a href="#top">Home</a><a href="#categories">Categories</a><a href="#products">Shop</a><a href="#story">The edit</a><a href="#reviews">Reviews</a>
    </nav>
  </header>

  <main id="top">
    <section class="hero-section">
      <div class="container">
        <div class="hero">
          <div class="hero-copy">
            <span class="eyebrow">THE GOOD THINGS EDIT · 2026</span>
            <h1>Make every day<br>a little more <span>colorful.</span></h1>
            <p>Meet your next everyday favourite. Explore feel-good essentials, playful details and clever finds picked to brighten your routine.</p>
            <a class="btn primary" href="#products">Explore the collection <i class="fa-solid fa-arrow-right"></i></a>
            <div class="hero-footnote">✦ &nbsp; A community of <strong>12k+ happy shoppers</strong></div>
          </div>
          <div class="hero-visual">
            <img src="https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1400&q=88" alt="A curated fashion collection" fetchpriority="high">
            <div class="floating-note"><small>Curated for you</small><strong>Color your everyday.</strong><span>Fresh finds. Feel-good prices.</span></div>
            <div class="hero-sticker"><i class="fa-solid fa-sparkles"></i><span>Find your<br>happy place</span></div>
          </div>
        </div>
      </div>
    </section>

    <div class="container">
      <div class="trust-strip" aria-label="Shopping benefits">
        <div class="trust-item"><i class="fa-solid fa-truck-fast"></i><div><strong>Free delivery</strong><small>On orders over $50</small></div></div>
        <div class="trust-item"><i class="fa-solid fa-arrow-rotate-left"></i><div><strong>Easy returns</strong><small>30-day return window</small></div></div>
        <div class="trust-item"><i class="fa-solid fa-shield-heart"></i><div><strong>Secure checkout</strong><small>Your details stay safe</small></div></div>
        <div class="trust-item"><i class="fa-solid fa-headset"></i><div><strong>Here to help</strong><small>Friendly customer care</small></div></div>
      </div>
    </div>

    <section class="mood-section section" id="moods">
      <div class="container">
        <div class="section-head">
          <div><span class="kicker">A FRESH WAY TO DISCOVER</span><h2>Shop a little differently.</h2><p class="sub">Pick a mood and find something that feels like you.</p></div>
          <a class="text-link" href="#products">Browse everything <i class="fa-solid fa-arrow-right"></i></a>
        </div>
        <div class="mood-grid">
          <a class="mood-card mood-fashion" href="#products">
            <img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=1100&q=85" alt="Colorful everyday fashion" loading="lazy">
            <span class="mood-tag">THE STYLE MOOD</span><div><h3>Wear your<br>own kind of cool.</h3><span>Explore fashion <i class="fa-solid fa-arrow-up-right-from-square"></i></span></div>
          </a>
          <a class="mood-card mood-tech" href="#products">
            <img src="https://images.unsplash.com/photo-1498049794561-7780e7231661?auto=format&fit=crop&w=900&q=85" alt="Modern technology accessories" loading="lazy">
            <span class="mood-tag">SMARTER DAYS</span><div><h3>Tech that clicks.</h3><span>Explore tech <i class="fa-solid fa-arrow-up-right-from-square"></i></span></div>
          </a>
          <a class="mood-card mood-home" href="#products">
            <img src="https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=900&q=85" alt="Warm and colorful home decor" loading="lazy">
            <span class="mood-tag">THE HOME MOOD</span><div><h3>Make space<br>for cozy.</h3><span>Explore home <i class="fa-solid fa-arrow-up-right-from-square"></i></span></div>
          </a>
          <a class="mood-card mood-gifts" href="#products">
            <img src="https://images.unsplash.com/photo-1549465220-1a8b9238cd48?auto=format&fit=crop&w=1100&q=85" alt="Thoughtfully wrapped gifts" loading="lazy">
            <span class="mood-tag">LITTLE SURPRISES</span><div><h3>Good things<br>to give.</h3><span>Find a gift <i class="fa-solid fa-arrow-up-right-from-square"></i></span></div>
          </a>
        </div>
      </div>
    </section>

    <section class="section" id="categories">
      <div class="container">
        <div class="section-head"><div><span class="kicker">A WORLD OF GOOD FINDS</span><h2>Find your kind of good.</h2><p class="sub">A little inspiration for whatever you're into.</p></div><a class="text-link" href="#products">Explore all <i class="fa-solid fa-arrow-right"></i></a></div>
        <div class="category-grid" id="categoryGrid"></div>
      </div>
    </section>

    <section class="section shop-section" id="products">
      <div class="container">
        <div class="section-head"><div><span class="kicker">PICKED WITH YOU IN MIND</span><h2>The latest & greatest.</h2><p class="sub">Good design, great quality, and pieces you'll reach for again.</p></div><a class="text-link" href="#products" id="clearFilters">See everything <i class="fa-solid fa-arrow-right"></i></a></div>
        <div class="shop-layout">
          <aside class="filter-panel" aria-label="Product filters">
            <h3>Browse the edit</h3>
            <span class="filter-label">Categories</span>
            <div class="filter-list" id="sidebarFilters">
              <button class="filter-option active" data-filter="All">All finds <small>10</small></button>
              <button class="filter-option" data-filter="Fashion">Fashion <small>02</small></button>
              <button class="filter-option" data-filter="Tech">Tech <small>02</small></button>
              <button class="filter-option" data-filter="Accessories">Accessories <small>01</small></button>
              <button class="filter-option" data-filter="Home">Home <small>03</small></button>
              <button class="filter-option" data-filter="Beauty">Beauty <small>01</small></button>
              <button class="filter-option" data-filter="Gifts">Gifts <small>01</small></button>
            </div>
            <div class="filter-divider"></div>
            <div class="filter-note"><i class="fa-regular fa-heart"></i> Save the pieces you love. Your wishlist is just one tap away.</div>
          </aside>
          <div class="shop-main">
            <div class="shop-heading">
              <div><h2 id="productHeading">All the good things</h2><p id="productSubheading">A few favourites worth getting to know.</p></div>
              <div class="shop-controls">
                <div class="layout-switch" role="group" aria-label="Product layout">
                  <button class="layout-btn active" id="gridView" type="button" aria-label="Grid view" aria-pressed="true"><i class="fa-solid fa-grip"></i></button>
                  <button class="layout-btn" id="listView" type="button" aria-label="List view" aria-pressed="false"><i class="fa-solid fa-list"></i></button>
                </div>
                <select class="sort-select" id="sortSelect" aria-label="Sort products"><option value="featured">Sort: Featured</option><option value="low">Price: Low to high</option><option value="high">Price: High to low</option></select>
              </div>
            </div>
            <div class="active-filters" id="filters">
              <button class="filter-chip active" data-filter="All">All finds</button>
              <button class="filter-chip" data-filter="Fashion">Fashion</button>
              <button class="filter-chip" data-filter="Tech">Tech</button>
              <button class="filter-chip" data-filter="Accessories">Accessories</button>
              <button class="filter-chip" data-filter="Home">Home</button>
              <button class="filter-chip" data-filter="Beauty">Beauty</button>
              <button class="filter-chip" data-filter="Gifts">Gifts</button>
            </div>
            <div class="products-grid" id="productGrid" aria-live="polite"></div>
          </div>
        </div>
      </div>
    </section>

    <section class="section" id="story">
      <div class="container">
        <div class="section-head"><div><span class="kicker">A LITTLE INSPIRATION</span><h2>Make room for good things.</h2><p class="sub">Considered collections for every corner of your life.</p></div></div>
        <div class="editorial-grid">
          <a class="editorial-card" href="#products"><img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=1100&q=85" alt="Curated everyday fashion" loading="lazy"><div class="editorial-copy"><small>WEAR IT WELL</small><h3>Everyday, elevated.</h3><span>Discover the edit <i class="fa-solid fa-arrow-right"></i></span></div></a>
          <a class="editorial-card" href="#products"><img src="https://images.unsplash.com/photo-1494438639946-1ebd1d20bf85?auto=format&fit=crop&w=1000&q=85" alt="Beautiful home details" loading="lazy"><div class="editorial-copy"><small>LIVE BEAUTIFULLY</small><h3>Details make a home.</h3><span>Find your little luxuries <i class="fa-solid fa-arrow-right"></i></span></div></a>
        </div>
      </div>
    </section>

    <section class="section" id="deals">
      <div class="container">
        <div class="deal-banner">
          <div class="deal-copy">
            <span class="kicker">THE CAN'T-MISS MOMENT</span>
            <h2>A little tech.<br>A lot of magic.</h2>
            <p>Powerful performance meets beautifully simple design. Make this week's standout find yours.</p>
            <div class="deal-price">$999 <del>$1,199</del></div>
            <div class="countdown" aria-label="Deal countdown"><div class="time-box"><b id="hours">24</b><small>Hours</small></div><div class="time-box"><b id="minutes">00</b><small>Mins</small></div><div class="time-box"><b id="seconds">00</b><small>Secs</small></div></div>
            <button class="btn primary" id="dealButton">Add the deal to bag <i class="fa-solid fa-arrow-right"></i></button>
          </div>
          <div class="deal-photo"><img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1100&q=85" alt="Premium laptop on a desk" loading="lazy"></div>
        </div>
      </div>
    </section>

    <section class="section" id="reviews">
      <div class="container">
        <div class="section-head"><div><span class="kicker">KIND WORDS</span><h2>Good things get shared.</h2><p class="sub">A few notes from the NexusShop community.</p></div></div>
        <div class="review-grid">
          <article class="review-card"><div class="stars">★★★★★</div><blockquote>“Beautifully curated products and a really smooth shopping experience. My new favourite place to browse.”</blockquote><div class="reviewer">Olivia Bennett<small>Verified customer</small></div></article>
          <article class="review-card"><div class="stars">★★★★★</div><blockquote>“The quality exceeded my expectations. Everything arrived quickly and felt thoughtfully packaged.”</blockquote><div class="reviewer">James Wilson<small>Verified customer</small></div></article>
          <article class="review-card"><div class="stars">★★★★★</div><blockquote>“Easy to find what I needed, lovely design, and genuinely helpful service. I'll definitely be back.”</blockquote><div class="reviewer">Sophia Carter<small>Verified customer</small></div></article>
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="newsletter">
          <div><span class="kicker">A GOOD EMAIL, OCCASIONALLY</span><h2>Stay in the know.</h2><p>Fresh finds, thoughtful ideas and 10% off your first order.</p></div>
          <div class="newsletter-form-wrap"><form class="newsletter-form" id="newsletterForm"><input id="newsletterEmail" type="email" placeholder="Your email address" aria-label="Your email address" required><button class="btn primary" type="submit">Count me in <i class="fa-solid fa-arrow-right"></i></button></form><div class="form-message" id="newsletterMessage" role="status"></div></div>
        </div>
      </div>
    </section>
  </main>

  <footer>
    <div class="container">
      <div class="footer-grid">
        <div class="footer-about"><a class="brand" href="#top"><span class="brand-mark"><i class="fa-solid fa-n"></i></span><span>Nexus<em>Shop.</em></span></a><p>Good finds for good days. Discover thoughtful essentials, everyday favourites and a little inspiration for wherever life takes you.</p></div>
        <div class="footer-col"><strong>Explore</strong><a href="#products">New arrivals</a><a href="#categories">Categories</a><a href="#deals">Special offers</a><a href="#story">The edit</a></div>
        <div class="footer-col"><strong>Customer care</strong><a href="#reviews">Reviews</a><a href="#top">Shipping & delivery</a><a href="#top">Returns & exchanges</a><a href="#top">Contact us</a></div>
        <div class="footer-col"><strong>Say hello</strong><a href="mailto:hello@nexusshop.example">hello@nexusshop.example</a><a href="#top">Monday – Friday</a><a href="#top">9:00 AM – 6:00 PM</a></div>
      </div>
      <div class="footer-bottom"><span>© <span id="year"></span> NexusShop. All good things reserved.</span><span>Made for the everyday.</span></div>
    </div>
  </footer>

  <div class="toast" id="toast" role="status" aria-live="polite"></div>

  <script>
    const products = [
      { id: 1, name: "The Everyday Leather Tote", category: "Fashion", price: 89, old: 119, rating: 4.9, reviews: 128, tag: "BESTSELLER", image: "https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=700&q=85" },
      { id: 2, name: "Studio Wireless Headphones", category: "Tech", price: 149, old: 189, rating: 4.8, reviews: 96, tag: "POPULAR", image: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=700&q=85" },
      { id: 3, name: "Minimal Ceramic Table Set", category: "Home", price: 54, old: 69, rating: 4.7, reviews: 74, tag: "NEW", image: "https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?auto=format&fit=crop&w=700&q=85" },
      { id: 4, name: "Classic Everyday Sneakers", category: "Fashion", price: 78, old: 99, rating: 4.9, reviews: 211, tag: "", image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=700&q=85" },
      { id: 5, name: "Sculpted Desk Lamp", category: "Home", price: 64, old: 82, rating: 4.6, reviews: 58, tag: "SALE", image: "https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=700&q=85" },
      { id: 6, name: "Modern Timepiece", category: "Accessories", price: 125, old: 159, rating: 4.8, reviews: 87, tag: "LIMITED", image: "https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=700&q=85" },
      { id: 7, name: "Compact Instant Camera", category: "Tech", price: 99, old: 129, rating: 4.7, reviews: 103, tag: "TRENDING", image: "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=700&q=85" },
      { id: 8, name: "Soft Knit Weekend Throw", category: "Home", price: 48, old: 65, rating: 4.9, reviews: 142, tag: "", image: "https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=700&q=85" },
      { id: 9, name: "Glow Ritual Skincare Set", category: "Beauty", price: 42, old: 58, rating: 4.8, reviews: 64, tag: "JUST IN", image: "https://images.unsplash.com/photo-1601049541289-9b1b7bbbfe19?auto=format&fit=crop&w=700&q=85" },
      { id: 10, name: "The Little Joy Gift Box", category: "Gifts", price: 36, old: 45, rating: 4.9, reviews: 91, tag: "GIFT PICK", image: "https://images.unsplash.com/photo-1549465220-1a8b9238cd48?auto=format&fit=crop&w=700&q=85" }
    ];

    const categories = [
      ["Fashion", "fa-shirt", "Style essentials"],
      ["Tech", "fa-headphones", "Smart everyday"],
      ["Accessories", "fa-gem", "Finishing touches"],
      ["Home", "fa-house", "Make it yours"],
      ["Beauty", "fa-spa", "Feel-good finds"],
      ["Gifts", "fa-gift", "Made to delight"]
    ];

    let cart = 0;
    let filter = "All";
    let wishlist = new Set();
    let showingWishlist = false;
    let toastTimer;

    const grid = document.getElementById("productGrid");
    const search = document.getElementById("searchInput");

    function toast(message) {
      const element = document.getElementById("toast");
      element.textContent = message;
      element.classList.add("show");
      clearTimeout(toastTimer);
      toastTimer = setTimeout(() => element.classList.remove("show"), 2300);
    }

    function renderCategories() {
      document.getElementById("categoryGrid").innerHTML = categories.map(category => `
        <button class="category-card category-${category[0].toLowerCase()}" type="button" data-category="${category[0]}">
          <span class="category-icon"><i class="fa-solid ${category[1]}"></i></span>
          <span><strong>${category[0]}</strong><small>${category[2]}</small></span>
        </button>
      `).join("");
    }

    function updateFilterStyles() {
      document.querySelectorAll("[data-filter]").forEach(button => {
        button.classList.toggle("active", button.dataset.filter === filter);
      });
    }

    function renderProducts() {
      let list = products.filter(product =>
        (filter === "All" || product.category === filter) &&
        (product.name + " " + product.category).toLowerCase().includes(search.value.trim().toLowerCase()) &&
        (!showingWishlist || wishlist.has(product.id))
      );

      const sort = document.getElementById("sortSelect").value;
      if (sort === "low") list.sort((a, b) => a.price - b.price);
      if (sort === "high") list.sort((a, b) => b.price - a.price);

      document.getElementById("productHeading").textContent = showingWishlist ? "Your wishlist" : (filter === "All" ? "All the good things" : filter + " favourites");
      document.getElementById("productSubheading").textContent = showingWishlist ? "The pieces you've saved for later." : "A few favourites worth getting to know.";

      grid.innerHTML = list.length ? list.map(product => `
        <article class="product-card">
          <div class="product-image">
            <img src="${product.image}" alt="${product.name}" loading="lazy">
            ${product.tag ? `<span class="product-tag ${product.tag === "SALE" ? "sale" : ""}">${product.tag}</span>` : ""}
            <button class="wish-btn ${wishlist.has(product.id) ? "on" : ""}" type="button" data-wish="${product.id}" aria-label="${wishlist.has(product.id) ? "Remove from" : "Add to"} wishlist"><i class="${wishlist.has(product.id) ? "fa-solid" : "fa-regular"} fa-heart"></i></button>
          </div>
          <div class="product-info">
            <div class="product-category">${product.category}</div>
            <div class="product-name" title="${product.name}">${product.name}</div>
            <div class="rating">★★★★★ <span>${product.rating} (${product.reviews})</span></div>
            <div class="price-row"><span class="price">$${product.price}</span><span class="old-price">$${product.old}</span></div>
            <button class="add-btn" type="button" data-add="${product.id}"><i class="fa-solid fa-plus"></i> &nbsp; Add to bag</button>
          </div>
        </article>
      `).join("") : `<div class="empty-state">${showingWishlist ? "Your wishlist is waiting for its first lovely find." : "No finds just yet. Try another search or category."}</div>`;

      updateFilterStyles();
    }

    function setFilter(value) {
      filter = value;
      showingWishlist = false;
      renderProducts();
    }

    function addToBag(id) {
      const product = products.find(item => item.id === id);
      if (!product) return;
      cart++;
      document.getElementById("cartCount").textContent = cart;
      toast(product.name + " added to your bag");
    }

    document.getElementById("categoryGrid").addEventListener("click", event => {
      const button = event.target.closest("[data-category]");
      if (!button) return;
      setFilter(button.dataset.category);
      document.getElementById("products").scrollIntoView({ behavior: "smooth" });
    });

    document.getElementById("sidebarFilters").addEventListener("click", event => {
      const button = event.target.closest("[data-filter]");
      if (button) setFilter(button.dataset.filter);
    });

    document.getElementById("filters").addEventListener("click", event => {
      const button = event.target.closest("[data-filter]");
      if (button) setFilter(button.dataset.filter);
    });

    grid.addEventListener("click", event => {
      const addButton = event.target.closest("[data-add]");
      const wishButton = event.target.closest("[data-wish]");
      if (addButton) addToBag(Number(addButton.dataset.add));
      if (wishButton) {
        const id = Number(wishButton.dataset.wish);
        if (wishlist.has(id)) wishlist.delete(id);
        else wishlist.add(id);
        renderProducts();
        toast(wishlist.has(id) ? "Saved to your wishlist" : "Removed from your wishlist");
      }
    });

    search.addEventListener("input", () => {
      showingWishlist = false;
      renderProducts();
    });

    const searchBox = document.querySelector(".search-box");
    searchBox.addEventListener("click", event => {
      if (window.matchMedia("(max-width: 760px)").matches && event.target !== search) {
        searchBox.classList.add("expanded");
        search.focus();
      }
    });
    search.addEventListener("blur", () => {
      if (window.matchMedia("(max-width: 760px)").matches && !search.value.trim()) {
        searchBox.classList.remove("expanded");
      }
    });
    document.getElementById("sortSelect").addEventListener("change", renderProducts);

    function setProductView(view) {
      const isList = view === "list";
      grid.classList.toggle("list-view", isList);
      document.getElementById("gridView").classList.toggle("active", !isList);
      document.getElementById("listView").classList.toggle("active", isList);
      document.getElementById("gridView").setAttribute("aria-pressed", String(!isList));
      document.getElementById("listView").setAttribute("aria-pressed", String(isList));
    }
    document.getElementById("gridView").addEventListener("click", () => setProductView("grid"));
    document.getElementById("listView").addEventListener("click", () => setProductView("list"));

    document.getElementById("clearFilters").addEventListener("click", () => {
      search.value = "";
      setFilter("All");
    });

    document.getElementById("cartButton").addEventListener("click", () => {
      toast(cart ? `Your bag has ${cart} item${cart === 1 ? "" : "s"}.` : "Your bag is waiting for something lovely.");
    });

    document.getElementById("wishlistTop").addEventListener("click", () => {
      showingWishlist = !showingWishlist;
      filter = "All";
      search.value = "";
      renderProducts();
      document.getElementById("products").scrollIntoView({ behavior: "smooth" });
      toast(showingWishlist ? "Showing your saved pieces" : "Showing all products");
    });

    document.getElementById("dealButton").addEventListener("click", () => {
      cart++;
      document.getElementById("cartCount").textContent = cart;
      toast("The special deal was added to your bag");
    });

    document.getElementById("newsletterForm").addEventListener("submit", event => {
      event.preventDefault();
      const email = document.getElementById("newsletterEmail");
      if (!email.checkValidity()) {
        email.reportValidity();
        return;
      }
      document.getElementById("newsletterMessage").textContent = "You're on the list — keep an eye on your inbox!";
      email.value = "";
    });

    const menuToggle = document.getElementById("menuToggle");
    const mobileNav = document.getElementById("mobileNav");
    menuToggle.addEventListener("click", () => {
      const isOpen = mobileNav.classList.toggle("open");
      menuToggle.innerHTML = `<i class="fa-solid ${isOpen ? "fa-xmark" : "fa-bars"}"></i>`;
      menuToggle.setAttribute("aria-expanded", String(isOpen));
    });
    mobileNav.querySelectorAll("a").forEach(link => link.addEventListener("click", () => {
      mobileNav.classList.remove("open");
      menuToggle.innerHTML = '<i class="fa-solid fa-bars"></i>';
      menuToggle.setAttribute("aria-expanded", "false");
    }));

    let countdownSeconds = 24 * 60 * 60;
    function updateCountdown() {
      const hours = Math.floor(countdownSeconds / 3600);
      const minutes = Math.floor((countdownSeconds % 3600) / 60);
      const seconds = countdownSeconds % 60;
      document.getElementById("hours").textContent = String(hours).padStart(2, "0");
      document.getElementById("minutes").textContent = String(minutes).padStart(2, "0");
      document.getElementById("seconds").textContent = String(seconds).padStart(2, "0");
      if (countdownSeconds > 0) countdownSeconds--;
    }
    updateCountdown();
    setInterval(updateCountdown, 1000);

    const themeToggle = document.getElementById("themeToggle");
    const savedTheme = localStorage.getItem("nexusshop-theme");
    const preferredTheme = window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
    function applyTheme(theme) {
      document.documentElement.dataset.theme = theme;
      const isDark = theme === "dark";
      themeToggle.innerHTML = `<i class="fa-solid ${isDark ? "fa-sun" : "fa-moon"}"></i>`;
      themeToggle.setAttribute("aria-label", isDark ? "Switch to light theme" : "Switch to dark theme");
      themeToggle.title = isDark ? "Switch to light theme" : "Switch to dark theme";
      document.querySelector('meta[name="theme-color"]').content = isDark ? "#111426" : "#f7f7ff";
    }
    applyTheme(savedTheme || preferredTheme);
    themeToggle.addEventListener("click", () => {
      const nextTheme = document.documentElement.dataset.theme === "dark" ? "light" : "dark";
      applyTheme(nextTheme);
      localStorage.setItem("nexusshop-theme", nextTheme);
    });

    document.getElementById("year").textContent = new Date().getFullYear();
    renderCategories();
    renderProducts();
  </script>
</body>
</html>
