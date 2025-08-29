// La clase Particula genera efectos visuales al producirse una colisión,
// mostrando partículas que se desvanecen y se mueven aleatoriamente.
class Particula {
  private float x, y;         // Posición de la partícula
  private float tamano;       // Tamaño (diámetro)
  private color colorParticula; // Color de la partícula
  private float vida;         // "Vida" de la partícula: controla la opacidad (desvanecimiento)
  
  // Constructor: inicializa la partícula en una posición determinada, con un color y vida completa
  public Particula(float x, float y, color col) {
    this.x = x;
    this.y = y;
    this.tamano = random(3, 10);
    this.colorParticula = col;
    this.vida = 255;
  }
  
  // Devuelve true si la partícula ha "muerto" (su opacidad se ha agotado)
  public boolean estaMuerta() { return vida <= 0; }
  
  // Actualiza la partícula: reduce la vida (para desvanecerla) y le da un movimiento aleatorio
  public void actualizar() {
    vida -= 8;
    x += random(-3, 3);
    y += random(-3, 3);
  }
  
  // Dibuja la partícula usando su vida como valor de opacidad
  public void dibujar() {
    noStroke();
    fill(colorParticula, vida);
    ellipse(x, y, tamano, tamano);
  }
}
