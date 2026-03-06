<%-- 
    Document   : home
    Created on : 5 mar 2026, 2:17:37 p. m.
    Author     : joser
--%>

<%@page import="model.pck.myapp.libros" %>
<%@page import="java.util.List" %> 
<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>La Libroteca</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Lato:wght@300;400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        :root {
            --cream: #f8f4ee;
            --dark-ink: #1a1008;
            --warm-brown: #5c3d1e;
            --gold: #c9952a;
            --gold-light: #e8c46a;
            --rust: #9e3a1f;
            --sage: #4a6741;
            --paper: #fdf6e3;
            --shadow-warm: rgba(92, 61, 30, 0.15);
        }

        * { box-sizing: border-box; }

        body {
            background-color: var(--cream);
            font-family: 'Lato', sans-serif;
            color: var(--dark-ink);
            min-height: 100vh;
        }

        /* ?? Navbar ?? */
        .navbar-libroteca {
            background: var(--dark-ink);
            border-bottom: 3px solid var(--gold);
            padding: 0.9rem 2rem;
        }

        .navbar-brand-custom {
            font-family: 'Playfair Display', serif;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--gold) !important;
            letter-spacing: 1px;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.6rem;
        }

        .navbar-brand-custom .brand-icon {
            font-size: 1.3rem;
            color: var(--gold-light);
        }

        .nav-link-custom {
            color: rgba(255,255,255,0.75) !important;
            font-size: 0.85rem;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            padding: 0.5rem 1.1rem !important;
            border-radius: 3px;
            text-decoration: none;
            transition: all 0.2s ease;
            border: 1px solid transparent;
        }

        .nav-link-custom:hover {
            color: var(--gold) !important;
            border-color: var(--gold);
            background: rgba(201,149,42,0.08);
        }

        .nav-link-custom.active-page {
            color: var(--gold) !important;
            border-color: var(--gold);
        }

        /* ?? Hero Banner ?? */
        .page-hero {
            background: linear-gradient(135deg, var(--dark-ink) 0%, #2d1a08 60%, var(--warm-brown) 100%);
            padding: 3rem 2rem 2.5rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .page-hero::before {
            content: '';
            position: absolute;
            inset: 0;
            background-image: repeating-linear-gradient(
                0deg, transparent, transparent 40px,
                rgba(201,149,42,0.04) 40px, rgba(201,149,42,0.04) 41px
            ),
            repeating-linear-gradient(
                90deg, transparent, transparent 40px,
                rgba(201,149,42,0.04) 40px, rgba(201,149,42,0.04) 41px
            );
        }

        .page-hero-title {
            font-family: 'Playfair Display', serif;
            font-size: 2.4rem;
            font-weight: 700;
            color: var(--cream);
            margin: 0;
            position: relative;
        }

        .page-hero-subtitle {
            color: var(--gold-light);
            font-size: 0.85rem;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-top: 0.4rem;
            font-weight: 300;
            position: relative;
        }

        .hero-divider {
            width: 60px;
            height: 2px;
            background: var(--gold);
            margin: 1rem auto 0;
            position: relative;
        }

        /* ?? Catalog Grid ?? */
        .catalog-section {
            padding: 3rem 1.5rem;
            max-width: 1400px;
            margin: 0 auto;
        }

        .section-label {
            font-size: 0.75rem;
            letter-spacing: 3px;
            text-transform: uppercase;
            color: var(--warm-brown);
            font-weight: 700;
            margin-bottom: 0.3rem;
        }

        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 1.6rem;
            color: var(--dark-ink);
            font-weight: 600;
            margin-bottom: 2rem;
            padding-bottom: 0.8rem;
            border-bottom: 2px solid var(--gold);
            display: inline-block;
        }

        /* ?? Book Card ?? */
        .book-card {
            background: #fff;
            border: none;
            border-radius: 4px;
            box-shadow: 0 2px 12px var(--shadow-warm), 0 1px 3px rgba(0,0,0,0.08);
            transition: transform 0.25s ease, box-shadow 0.25s ease;
            overflow: hidden;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .book-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px var(--shadow-warm), 0 4px 10px rgba(0,0,0,0.1);
        }

        /* ?? Book Cover Image ?? */
        .book-cover-wrapper {
            position: relative;
            width: 100%;
            height: 220px;
            background: linear-gradient(160deg, #e8dcc8, #d4c5a9);
            overflow: hidden;
            flex-shrink: 0;
        }

        .book-cover-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            transition: transform 0.35s ease;
        }

        .book-card:hover .book-cover-wrapper img {
            transform: scale(1.04);
        }

        .book-cover-placeholder {
            width: 100%;
            height: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            background: linear-gradient(160deg, #e8dcc8, #c9b99a);
            color: var(--warm-brown);
            gap: 0.4rem;
        }

        .book-cover-placeholder i {
            font-size: 2.5rem;
            opacity: 0.5;
        }

        .book-cover-placeholder span {
            font-size: 0.7rem;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            opacity: 0.5;
            font-weight: 700;
        }

        /* ?? Stock Badge ?? */
        .stock-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background: var(--sage);
            color: #fff;
            font-size: 0.65rem;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            padding: 3px 8px;
            border-radius: 2px;
        }

        .stock-badge.low {
            background: var(--rust);
        }

        /* ?? Card Body ?? */
        .book-card .card-body {
            padding: 1.2rem 1.3rem;
            display: flex;
            flex-direction: column;
            flex: 1;
        }

        .book-title {
            font-family: 'Playfair Display', serif;
            font-size: 1rem;
            font-weight: 600;
            color: var(--dark-ink);
            line-height: 1.35;
            margin-bottom: 0.3rem;
        }

        .book-author {
            font-size: 0.8rem;
            color: var(--warm-brown);
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            margin-bottom: auto;
        }

        .book-meta {
            margin-top: 1rem;
            padding-top: 0.8rem;
            border-top: 1px solid #f0e8d8;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .book-price {
            font-family: 'Playfair Display', serif;
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--warm-brown);
        }

        .book-stock-text {
            font-size: 0.72rem;
            color: #888;
            text-align: right;
        }

        /* ?? Card Actions ?? */
        .card-actions {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0.5rem;
            padding: 0.8rem 1.3rem 1.2rem;
        }

        .btn-edit {
            background: var(--dark-ink);
            color: #fff;
            border: none;
            border-radius: 3px;
            font-size: 0.75rem;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            padding: 0.5rem;
            text-decoration: none;
            text-align: center;
            transition: background 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.3rem;
        }

        .btn-edit:hover {
            background: var(--warm-brown);
            color: #fff;
        }

        .btn-delete {
            background: transparent;
            color: var(--rust);
            border: 1.5px solid var(--rust);
            border-radius: 3px;
            font-size: 0.75rem;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            padding: 0.5rem;
            text-decoration: none;
            text-align: center;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.3rem;
        }

        .btn-delete:hover {
            background: var(--rust);
            color: #fff;
        }

        /* ?? Empty State ?? */
        .empty-state {
            text-align: center;
            padding: 5rem 2rem;
            color: var(--warm-brown);
        }

        .empty-state i {
            font-size: 3.5rem;
            opacity: 0.35;
            display: block;
            margin-bottom: 1rem;
        }

        .empty-state p {
            font-family: 'Playfair Display', serif;
            font-size: 1.2rem;
            opacity: 0.6;
        }

        /* ?? Footer ?? */
        .site-footer {
            background: var(--dark-ink);
            color: rgba(255,255,255,0.4);
            text-align: center;
            font-size: 0.75rem;
            letter-spacing: 1px;
            padding: 1.2rem;
            margin-top: 3rem;
            border-top: 2px solid var(--gold);
        }

        /* ?? Responsive ?? */
        @media (max-width: 576px) {
            .page-hero-title { font-size: 1.7rem; }
            .catalog-section { padding: 2rem 1rem; }
        }
    </style>
</head>
<body>

<!-- ?????????? NAVBAR ?????????? -->
<nav class="navbar navbar-libroteca navbar-expand-lg">
    <div class="container-fluid">
        <a class="navbar-brand-custom" href="#">
            <i class="bi bi-book-half brand-icon"></i>
            La Libroteca
        </a>

        <button class="navbar-toggler border-0" type="button"
                data-bs-toggle="collapse" data-bs-target="#mainNav"
                style="filter: brightness(0) invert(1);">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="mainNav">
            <div class="navbar-nav gap-2 align-items-center">
                <a class="nav-link-custom active-page" href="mylibraryServlet">
                    <i class="bi bi-collection me-1"></i>Libros
                </a>
                <a class="nav-link-custom" href="register.jsp">
                    <i class="bi bi-plus-circle me-1"></i>Agregar nuevo libro
                </a>
            </div>
        </div>
    </div>
</nav>

<!-- ?????????? HERO ?????????? -->
<div class="page-hero">
    <p class="page-hero-subtitle">Catálogo de obras</p>
    <h1 class="page-hero-title">Nuestra Colección</h1>
    <div class="hero-divider"></div>
</div>

<!-- ?????????? CATALOG ?????????? -->
<%
    List<libros> list = (List<libros>)request.getAttribute("librosList");
%>

<div class="catalog-section">
    <div class="section-label">Inventario actual</div>
    <h2 class="section-title">Todos los libros</h2>

    <% if (list == null || list.isEmpty()) { %>
        <div class="empty-state">
            <i class="bi bi-bookshelf"></i>
            <p>No hay libros en el catálogo todavía.</p>
            <a href="register.jsp" class="btn-edit d-inline-flex mt-2" style="padding:0.6rem 1.4rem; text-decoration:none;">
                <i class="bi bi-plus-circle"></i> Agregar el primero
            </a>
        </div>
    <% } else { %>
    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-xl-4 g-4">
        <% for (libros LibrosINS : list) {
            int stockQty = LibrosINS.getStock();
            String imagen = LibrosINS.getImagen();
            boolean hasImage = imagen != null && !imagen.trim().isEmpty();
        %>
        <div class="col">
            <div class="book-card">

                <!-- Cover image -->
                <div class="book-cover-wrapper">
                    <% if (hasImage) { %>
                        <img src="<%= imagen %>" alt="Portada de <%= LibrosINS.getNombre() %>"
                             onerror="showPlaceholder(this.parentElement)">
                    <% } else { %>
                        <div class="book-cover-placeholder">
                            <i class="bi bi-book"></i>
                            <span>Sin portada</span>
                        </div>
                    <% } %>

                    <!-- Stock badge -->
                    <span class="stock-badge <%= (stockQty <= 3) ? "low" : "" %>">
                        <i class="bi bi-layers-fill"></i> <%= stockQty %>
                    </span>
                </div>

                <!-- Card Body -->
                <div class="card-body">
                    <h5 class="book-title"><%= LibrosINS.getNombre() %></h5>
                    <p class="book-author"><i class="bi bi-pen me-1"></i><%= LibrosINS.getAutor() %></p>

                    <div class="book-meta">
                        <span class="book-price">Precio: <%= LibrosINS.getPrecio() %></span>
                        <span class="book-stock-text">
                            <i class="bi bi-box-seam"></i><br>
                            <%= stockQty %> disponibles
                        </span>
                    </div>
                </div>

                <!-- Actions -->
                <div class="card-actions">
                    <a href="mylibraryServlet?Action=Edit&id=<%= LibrosINS.getId() %>" class="btn-edit">
                        <i class="bi bi-pencil"></i> Editar
                    </a>
                    <a href="mylibraryServlet?Action=Delete&id=<%= LibrosINS.getId() %>" class="btn-delete"
                       onclick="return confirm('¿Eliminar este libro del catálogo?')">
                        <i class="bi bi-trash"></i> Eliminar
                    </a>
                </div>

            </div>
        </div>
        <% } %>
    </div>
    <% } %>
</div>

<!-- ?????????? FOOTER ?????????? -->
<footer class="site-footer">
    LA LIBROTECA &nbsp;·&nbsp; SISTEMA DE GESTIÓN DE INVENTARIO
</footer>

<script>
    function showPlaceholder(wrapper) {
        wrapper.innerHTML =
            '<div class="book-cover-placeholder">' +
            '<i class="bi bi-book"></i>' +
            '<span>Sin portada</span>' +
            '</div>';
    }
</script>
</body>
</html>
