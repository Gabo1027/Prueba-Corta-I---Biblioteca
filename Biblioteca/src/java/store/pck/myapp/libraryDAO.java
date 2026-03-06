/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package store.pck.myapp;

import database.pck.myapp.database;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.pck.myapp.libros;


public class libraryDAO {
    
 public List<libros> findAll() {
        try {

            List<libros> list = new ArrayList<>();
            database db = new database();
            Connection conn = db.getConnection();
            
            PreparedStatement pstat =
            conn.prepareStatement("SELECT * FROM libros;");

            
            ResultSet rs = pstat.executeQuery();
     
            while (rs.next()) {
                libros LibrosINS = new libros() ;
                LibrosINS.setId(rs.getInt("id"));
                LibrosINS.setNombre(rs.getString("nombre"));
                LibrosINS.setAutor(rs.getString("autor"));
                LibrosINS.setPrecio(rs.getDouble("precio"));
                LibrosINS.setStock(rs.getInt("stock"));
                LibrosINS.setImagen(rs.getString("imagen"));
                list.add(LibrosINS);
            }
        
            return list;    
        } catch(SQLException ex) {
            return null;  
        } 
    }
    
    public libros findbookbyID(int id) {
        try {
            database db = new database();
            Connection conn = db.getConnection();
            
            PreparedStatement pstat =
            conn.prepareStatement("SELECT * FROM libros WHERE id = ?;");

            pstat.setInt(1, id);
            
            ResultSet rs = pstat.executeQuery();
     
            while (rs.next()) {
                libros LibrosINS = new libros();
                LibrosINS.setId(rs.getInt("id"));
                LibrosINS.setNombre(rs.getString("nombre"));
                LibrosINS.setAutor(rs.getString("autor"));
                LibrosINS.setPrecio(rs.getDouble("precio"));
                LibrosINS.setStock(rs.getInt("stock"));
                LibrosINS.setImagen(rs.getString("Imagen"));
                return LibrosINS;
            }  
            return null;
        } catch(SQLException ex) {
            return null;  
        } 
    }
    
    public void insertBook(libros LibrosINS) {
        database db = new database();
        
       Connection conn = db.getConnection();
 
        try {
            PreparedStatement pstat =
            conn.prepareStatement("INSERT INTO libros (nombre, autor, precio, stock, imagen) VALUES (?, ? , ?, ?, ?) ;");
            
            pstat.setString(1, LibrosINS.getNombre());
            pstat.setString(2, LibrosINS.getAutor());
            pstat.setDouble(3, LibrosINS.getPrecio());
            pstat.setInt(4, LibrosINS.getStock());
            pstat.setString(5, LibrosINS.getImagen());
            
            pstat.executeUpdate();
            
        } catch (SQLException ex) {
            System.getLogger(libraryDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
           
    }
    
        public void updateBook(libros LibrosINS) {
        database db = new database();
        
       Connection conn = db.getConnection();
 
        try {
            PreparedStatement pstat =
            conn.prepareStatement("UPDATE libros SET nombre = ?, autor = ?, precio = ?, stock = ?, imagen = ? WHERE id = ?; ");
            
            pstat.setString(1, LibrosINS.getNombre());
            pstat.setString(2, LibrosINS.getAutor());
            pstat.setDouble(3, LibrosINS.getPrecio());
            pstat.setInt(4, LibrosINS.getStock());
            pstat.setString(5, LibrosINS.getImagen());
            pstat.setInt(6, LibrosINS.getId());
            
            pstat.executeUpdate();
            
        } catch (SQLException ex) {
            System.getLogger(libraryDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        }
       
        
       public void deleteBook(int id) {
       database db = new database();
       Connection conn = db.getConnection();
 
        try {
            PreparedStatement pstat =
            conn.prepareStatement("DELETE FROM libros WHERE id = ?;");
            
            pstat.setInt(1, id);
            
            pstat.executeUpdate();
            
        } catch (SQLException ex) {
            System.getLogger(libraryDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        } 
}
