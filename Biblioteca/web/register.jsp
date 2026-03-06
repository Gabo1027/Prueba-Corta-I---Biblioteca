<%-- 
    Document   : register
    Created on : 5 mar 2026, 2:19:11 p. m.
    Author     : joser
--%>

<%@page import="model.pck.myapp.libros"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>La Libroteca — Registro</title>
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

        /* ── Navbar ── */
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

        .brand-icon { font-size: 1.3rem; color: var(--gold-light); }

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

        /* ── Page Layout ── */
        .form-page {
            min-height: calc(100vh - 68px);
            display: flex;
            align-items: stretch;
        }

        /* ── Sidebar Panel ── */
        .form-sidebar {
            width: 380px;
            flex-shrink: 0;
            background: var(--dark-ink);
            padding: 3rem 2.5rem;
            display: flex;
            flex-direction: column;
            position: relative;
            overflow: hidden;
        }

        .form-sidebar::before {
            content: '';
            position: absolute;
            inset: 0;
            background-image: repeating-linear-gradient(
                -45deg, transparent, transparent 20px,
                rgba(201,149,42,0.03) 20px, rgba(201,149,42,0.03) 21px
            );
        }

        .sidebar-eyebrow {
            font-size: 0.7rem;
            letter-spacing: 3px;
            text-transform: uppercase;
            color: var(--gold);
            font-weight: 700;
            margin-bottom: 0.5rem;
            position: relative;
        }

        .sidebar-title {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 700;
            color: var(--cream);
            line-height: 1.2;
            margin-bottom: 1.5rem;
            position: relative;
        }

        .sidebar-divider {
            width: 40px;
            height: 2px;
            background: var(--gold);
            margin-bottom: 1.8rem;
            position: relative;
        }

        .sidebar-desc {
            color: rgba(255,255,255,0.45);
            font-size: 0.85rem;
            line-height: 1.7;
            font-weight: 300;
            position: relative;
        }

        /* Cover Preview in Sidebar */
        .cover-preview-area {
            margin-top: auto;
            position: relative;
        }

        .cover-preview-label {
            font-size: 0.65rem;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: rgba(255,255,255,0.3);
            font-weight: 700;
            margin-bottom: 0.7rem;
        }

        .cover-preview-box {
            width: 100%;
            aspect-ratio: 2/3;
            max-height: 240px;
            background: linear-gradient(160deg, #2d1a08, #1a1008);
            border: 1px solid rgba(201,149,42,0.25);
            border-radius: 4px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .cover-preview-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 3px;
        }

        .cover-preview-placeholder {
            color: rgba(255,255,255,0.2);
            text-align: center;
        }

        .cover-preview-placeholder i { font-size: 2.5rem; }
        .cover-preview-placeholder p {
            font-size: 0.65rem;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin: 0.5rem 0 0;
        }

        /* ── Form Panel ── */
        .form-panel {
            flex: 1;
            background: var(--paper);
            padding: 3.5rem 3rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        /* ── Custom Inputs ── */
        .field-group {
            margin-bottom: 1.4rem;
        }

        .field-label {
            font-size: 0.7rem;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: var(--warm-brown);
            margin-bottom: 0.4rem;
            display: flex;
            align-items: center;
            gap: 0.4rem;
        }

        .field-input {
            width: 100%;
            border: none;
            border-bottom: 2px solid #d4c5a9;
            background: transparent;
            padding: 0.6rem 0.2rem;
            font-family: 'Lato', sans-serif;
            font-size: 0.95rem;
            color: var(--dark-ink);
            transition: border-color 0.2s;
            outline: none;
            border-radius: 0;
        }

        .field-input:focus {
            border-bottom-color: var(--gold);
            background: transparent;
        }

        .field-input::placeholder {
            color: #c9b99a;
            font-style: italic;
        }

        .field-input[type="number"] { -moz-appearance: textfield; }
        .field-input[type="number"]::-webkit-inner-spin-button { -webkit-appearance: none; }

        /* ── Submit Button ── */
        .btn-submit {
            background: var(--dark-ink);
            color: var(--gold);
            border: 2px solid var(--dark-ink);
            font-family: 'Lato', sans-serif;
            font-size: 0.8rem;
            font-weight: 700;
            letter-spacing: 2.5px;
            text-transform: uppercase;
            padding: 0.85rem 2.5rem;
            border-radius: 3px;
            cursor: pointer;
            transition: all 0.25s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            margin-top: 0.5rem;
        }

        .btn-submit:hover {
            background: var(--gold);
            border-color: var(--gold);
            color: var(--dark-ink);
        }

        .btn-cancel {
            background: transparent;
            color: var(--warm-brown);
            border: none;
            font-size: 0.8rem;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            padding: 0.85rem 1.5rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
            transition: color 0.2s;
            cursor: pointer;
            margin-top: 0.5rem;
        }

        .btn-cancel:hover { color: var(--dark-ink); }

        /* ── Responsive ── */
        @media (max-width: 900px) {
            .form-page { flex-direction: column; }
            .form-sidebar {
                width: 100%;
                padding: 2rem 1.5rem;
                flex-direction: row;
                flex-wrap: wrap;
                align-items: flex-start;
                gap: 1rem;
            }
            .sidebar-content { flex: 1; min-width: 200px; }
            .cover-preview-area { width: 140px; margin-top: 0; }
            .cover-preview-box { max-height: 200px; }
            .form-panel { padding: 2rem 1.5rem; }
        }

        @media (max-width: 576px) {
            .form-sidebar { flex-direction: column; }
            .cover-preview-area { width: 100%; max-width: 180px; }
        }

        /* ── Footer ── */
        .site-footer {
            background: var(--dark-ink);
            color: rgba(255,255,255,0.4);
            text-align: center;
            font-size: 0.75rem;
            letter-spacing: 1px;
            padding: 1.2rem;
            border-top: 2px solid var(--gold);
        }
    </style>
</head>
<body>

<!-- ══════════ NAVBAR ══════════ -->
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
                <a class="nav-link-custom" href="mylibraryServlet">
                    <i class="bi bi-collection me-1"></i>Libros
                </a>
                <a class="nav-link-custom active-page" href="register.jsp">
                    <i class="bi bi-plus-circle me-1"></i>Agregar nuevo libro
                </a>
            </div>
        </div>
    </div>
</nav>

<!-- ══════════ FORM PAGE ══════════ -->
<%
    libros LibrosINS = (libros)request.getAttribute("Libro");
    boolean isEdit = (LibrosINS != null);
    String imagenActual = isEdit ? LibrosINS.getImagen() : "";
    boolean hasImagen = imagenActual != null && !imagenActual.trim().isEmpty();
%>

<div class="form-page">

    <!-- Sidebar -->
    <div class="form-sidebar">
        <div class="sidebar-content">
            <p class="sidebar-eyebrow"><i class="bi bi-<%= isEdit ? "pencil-square" : "plus-circle" %> me-1"></i><%= isEdit ? "Modificar" : "Registrar" %></p>
            <h2 class="sidebar-title"><%= isEdit ? "Editar libro" : "Nuevo libro" %></h2>
            <div class="sidebar-divider"></div>
            <p class="sidebar-desc">
                <%= isEdit
                    ? "Actualiza los datos del libro seleccionado. Los cambios se reflejarán inmediatamente en el catálogo."
                    : "Completa el formulario para agregar una nueva obra al inventario de La Libroteca." %>
            </p>
        </div>

        <!-- Cover preview -->
        <div class="cover-preview-area">
            <p class="cover-preview-label"><i class="bi bi-image me-1"></i>Vista previa de portada</p>
            <div class="cover-preview-box" id="coverPreviewBox">
                <% if (hasImagen) { %>
                    <img id="coverPreviewImg" src="<%= imagenActual %>"
                         alt="Portada"
                         onerror="document.getElementById('coverPreviewBox').innerHTML=noImgHTML()">
                <% } else { %>
                    <div class="cover-preview-placeholder">
                        <i class="bi bi-card-image"></i>
                        <p>Sin portada</p>
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <!-- Form Panel -->
    <div class="form-panel">
        <form method="POST" action="mylibraryServlet">
            <input type="hidden" name="id" value='<%= isEdit ? LibrosINS.getId() : "" %>'>

            <!-- Nombre -->
            <div class="field-group">
                <label class="field-label" for="txtNombre">
                    <i class="bi bi-bookmark"></i> Nombre del libro
                </label>
                <input class="field-input" type="text" id="txtNombre" name="txtNombre"
                       placeholder="Ej. Cien años de soledad"
                       value='<%= isEdit ? LibrosINS.getNombre() : "" %>'>
            </div>

            <!-- Autor -->
            <div class="field-group">
                <label class="field-label" for="txtAutor">
                    <i class="bi bi-person"></i> Autor
                </label>
                <input class="field-input" type="text" id="txtAutor" name="txtAutor"
                       placeholder="Ej. Gabriel García Márquez"
                       value='<%= isEdit ? LibrosINS.getAutor() : "" %>'>
            </div>

            <!-- Precio + Stock (fila) -->
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem;">
                <div class="field-group">
                    <label class="field-label" for="txtPrecio">
                        <i class="bi bi-cash"></i> Precio (₡)
                    </label>
                    <input class="field-input" type="number" id="txtPrecio" name="txtPrecio"
                           placeholder="0.00" step="0.01" min="0"
                           value='<%= isEdit ? LibrosINS.getPrecio() : "" %>'>
                </div>

                <div class="field-group">
                    <label class="field-label" for="txtStock">
                        <i class="bi bi-boxes"></i> Stock disponible
                    </label>
                    <input class="field-input" type="number" id="txtStock" name="txtStock"
                           placeholder="0" min="0"
                           value='<%= isEdit ? LibrosINS.getStock() : "" %>'>
                </div>
            </div>

            <!-- Imagen URL -->
            <div class="field-group">
                <label class="field-label" for="txtImagen">
                    <i class="bi bi-image"></i> URL de portada
                </label>
                <input class="field-input" type="text" id="txtImagen" name="txtImagen"
                       placeholder="https://... (URL de la imagen de portada)"
                       value='<%= isEdit ? LibrosINS.getImagen() : "" %>'
                       oninput="previewCover(this.value)">
            </div>

            <!-- Buttons -->
            <div style="display: flex; align-items: center; flex-wrap: wrap; gap: 0.5rem; margin-top: 1rem;">
                <button type="submit" class="btn-submit">
                    <i class="bi bi-<%= isEdit ? "check-lg" : "floppy" %>"></i>
                    <%= isEdit ? "Guardar cambios" : "Registrar libro" %>
                </button>
                <a href="mylibraryServlet" class="btn-cancel">
                    <i class="bi bi-arrow-left"></i> Cancelar
                </a>
            </div>
        </form>
    </div>
</div>

<!-- ══════════ FOOTER ══════════ -->
<footer class="site-footer">
    LA LIBROTECA &nbsp;·&nbsp; SISTEMA DE GESTIÓN DE INVENTARIO
</footer>

<script>
    var previewTimer = null;

    function previewCover(url) {
        // Debounce: esperar 600ms desde que el usuario deja de escribir
        clearTimeout(previewTimer);
        previewTimer = setTimeout(function() { loadPreview(url); }, 600);
    }

    function loadPreview(url) {
        var box = document.getElementById('coverPreviewBox');
        if (!url || url.trim() === '') {
            showEmpty(box);
            return;
        }
        // Mostrar spinner mientras carga
        box.innerHTML = '<div class="cover-preview-placeholder"><i class="bi bi-arrow-repeat" style="animation:spin 1s linear infinite"></i><p>Cargando...</p></div>';

        var img = document.createElement('img');
        img.style.cssText = 'width:100%;height:100%;object-fit:cover;border-radius:3px;';
        img.alt = 'Vista previa de portada';

        img.onload = function() {
            box.innerHTML = '';
            box.appendChild(img);
        };
        img.onerror = function() {
            box.innerHTML = '<div class="cover-preview-placeholder"><i class="bi bi-exclamation-circle" style="color:#9e3a1f"></i><p>No se pudo cargar</p></div>';
        };

        // Asignar src DESPUÉS de definir onload/onerror
        img.src = url;
    }

    function showEmpty(box) {
        box.innerHTML = '<div class="cover-preview-placeholder"><i class="bi bi-card-image"></i><p>Sin portada</p></div>';
    }
</script>

<style>
@keyframes spin { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }
</style>

</body>
</html>
