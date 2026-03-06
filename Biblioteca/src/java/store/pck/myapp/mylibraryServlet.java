/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package store.pck.myapp;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.pck.myapp.libros;


public class mylibraryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String action = request.getParameter("Action");
        libraryDAO dao = new libraryDAO();

        if (action == null) {
            // Cargar lista y mostrar home
            List<libros> list = dao.findAll();
            request.setAttribute("librosList", list);
            request.getRequestDispatcher("home.jsp").forward(request, response);

        } else if (action.equals("Edit")) {
            String id = request.getParameter("id");
            libros LibrosINS = dao.findbookbyID(Integer.parseInt(id));
            request.setAttribute("Libro", LibrosINS);
            request.getRequestDispatcher("register.jsp").forward(request, response);

        } else if (action.equals("Delete")) {
            String id = request.getParameter("id");
            dao.deleteBook(Integer.parseInt(id));
            response.sendRedirect("mylibraryServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String id = request.getParameter("id");
        String nombre = request.getParameter("txtNombre");
        String autor = request.getParameter("txtAutor");
        double precio = Double.parseDouble(request.getParameter("txtPrecio"));
        int stock = Integer.parseInt(request.getParameter("txtStock"));
        String imagen = request.getParameter("txtImagen");

        libros LibrosINS = new libros();

        LibrosINS.setNombre(nombre);
        LibrosINS.setAutor(autor);
        LibrosINS.setPrecio(precio);
        LibrosINS.setStock(stock);
        LibrosINS.setImagen(imagen);

        libraryDAO dao = new libraryDAO();

        if (id.equals("")) {
            dao.insertBook(LibrosINS);
        } else {
            LibrosINS.setId(Integer.parseInt(id));
            dao.updateBook(LibrosINS);
        }

        response.sendRedirect("mylibraryServlet");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}