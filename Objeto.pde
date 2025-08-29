// La clase Objeto representa los elementos (planetas) en el lienzo.
// Se distingue entre "estar cerca" (para cambiar a rojo) y colisión real (para otros efectos).
class Objeto {
  private float x, y;                  // Posición del objeto
  private float tamano;                // Diámetro del objeto
  private color colorNormal, colorCerca; // Color normal y color cuando el jugador está cerca
  private boolean visible;             // Indica si el objeto se muestra
  private boolean colisionando;        // Indica si se detecta colisión real
  private boolean cerca;               // Indica si el objeto está en el umbral de proximidad
  
  // Constructor: recibe posición y un color base
  public Objeto(float x, float y, color c) {
    this.x = x;
    this.y = y;
    this.tamano = 40;
    this.colorNormal = c;
    this.colorCerca = color(255, 0, 0); // Rojo cuando el jugador está cerca
    this.visible = true;
  }
  
  // Métodos accesores GET
  public float getX() { return x; }
  public float getY() { return y; }
  public float getTamano() { return tamano; }
  public boolean isVisible() { return visible; }
  
  // Actualiza las variables "cerca" y "colisionando" según la posición del jugador y el umbral dado.
  public boolean estaCerca(float jugadorX, float jugadorY, float umbral) {
    if (!visible) {
      cerca = false;
      colisionando = false;
      return false;
    }
    float distancia = dist(x, y, jugadorX, jugadorY);
    cerca = (distancia < umbral);                // Se marca como cercano si la distancia es menor al umbral
    colisionando = (distancia < (tamano / 2));     // Se define colisión real si la distancia es menor al radio
    return cerca;
  }
  
  // Retorna el estado de colisión (útil para efectos visuales adicionales)
  public boolean estaColisionando() {
    return colisionando;
  }
  
  // Hace que el objeto desaparezca (por ejemplo, al ser "comido")
  public void desaparecer() {
    visible = false;
  }
  
  // Dibuja el objeto: 
  // - Se dibuja en verde si hay colisión real,
  // - En rojo si sólo está cerca,
  // - En su color normal en otro caso.
  public void dibujar() {
    if (!visible) return;
    if (colisionando) {
      fill(color(0, 255, 0));  // Verde: colisión real
    } else if (cerca) {
      fill(colorCerca);        // Rojo: proximidad
    } else {
      fill(colorNormal);       // Color normal
    }
    ellipse(x, y, tamano, tamano);
  }
}
