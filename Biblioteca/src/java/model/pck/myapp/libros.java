/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.pck.myapp;


public class libros {
    
   private int id ;
   private String Nombre;
   private String Autor;
   private double Precio;
   private int Stock; 
   private String Imagen;
   
    public libros() {
    }
   
   public libros( int _id, String _nombre, String _autor, double _precio, int _stock, String _imagen)
   {
       this.id = _id;
       this.Nombre = _nombre;
       this.Autor = _autor;
       this.Precio = _precio;
       this.Stock = _stock;
       this.Imagen = _imagen;
   }
   
   public int getId() { return id; }
   public String getNombre() { return Nombre; }
   public String getAutor() { return Autor; }
   public double getPrecio() { return Precio; }
   public int getStock() { return Stock; }
   public String getImagen() { return Imagen; }
   
   public void setId(int id) { this.id = id; }
   public void setNombre(String Nombre) { this.Nombre = Nombre; }
   public void setAutor(String Autor) { this.Autor = Autor; }
   public void setPrecio(double Precio) { this.Precio = Precio; }
   public void setStock(int Stock) { this.Stock = Stock; } 
   public void setImagen(String Imagen) { this.Imagen = Imagen; }
}
