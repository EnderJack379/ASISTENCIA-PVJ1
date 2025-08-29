// La clase Jugador controla al personaje principal
class Jugador {
  private float x, y;           // Posición (centro) del jugador
  private float tamano;         // Diámetro del jugador
  private float velocidad;      // Velocidad de movimiento
  private boolean estaInmune;   // Indica si el jugador está temporalmente inmune tras una colisión
  private float tamanoMaximo = 80; // Tamaño máximo permitido
  
  // Variables privadas que controlan el movimiento
  private boolean arriba, abajo, izquierda, derecha;
  
  // Constructor: posiciona al jugador en el centro y define valores iniciales
  public Jugador() {
    this.x = width / 2;
    this.y = height / 2;
    this.tamano = 30;
    this.velocidad = 2.5;
    this.estaInmune = false;
    arriba = abajo = izquierda = derecha = false;
  }
  
  // Métodos accesores GET
  public float getX() { return x; }
  public float getY() { return y; }
  public float getTamano() { return tamano; }
  
  // Setter para el tamaño, usando constrain para limitar su valor
  public void setTamano(float tamano) {
    this.tamano = constrain(tamano, 10, tamanoMaximo);
  }
  
  // Métodos SET para modificar el estado del movimiento
  public void setArriba(boolean estado) { arriba = estado; }
  public void setAbajo(boolean estado) { abajo = estado; }
  public void setIzquierda(boolean estado) { izquierda = estado; }
  public void setDerecha(boolean estado) { derecha = estado; }
  
  // Métodos para modificar la posición (usando constrain para no salir de la pantalla)
  public void setX(float nuevaX) { x = constrain(nuevaX, 0, width); }
  public void setY(float nuevaY) { y = constrain(nuevaY, 0, height); }
  
  // Método mover: actualiza la posición del jugador según las teclas presionadas
  public void mover() {
    if (arriba)    setY(y - velocidad);
    if (abajo)     setY(y + velocidad);
    if (izquierda) setX(x - velocidad);
    if (derecha)   setX(x + velocidad);
  }
  
  // Dibuja al jugador en el lienzo
  public void dibujar() {
    fill(#D189FF);
    ellipse(x, y, tamano, tamano);
  }
  
  // Actualiza al jugador: mueve y verifica la colisión con cada objeto.
  // La colisión se define como la situación en la que la distancia entre centros es menor que la suma de los radios.
  public void actualizar(ArrayList<Objeto> objetos, float umbral) {
    mover();
    // Calcula el rango actual dinámico (proporcional al tamaño del jugador)
    float rangoActual = umbral * (tamano / 30.0);
    for (Objeto obj : objetos) {
      if (obj.isVisible() && obj.estaCerca(x, y, rangoActual)) {
        float d = dist(x, y, obj.getX(), obj.getY());
        // Suma de radios: (radio del jugador + radio del objeto)
        float sumaRadios = (tamano / 2) + (obj.getTamano() / 2);
        if (d < sumaRadios && !estaInmune) {
          // El objeto se "come": genera partículas, desaparece, el jugador crece y se incrementa el contador
          generarParticulas(obj.getX(), obj.getY());
          obj.desaparecer();
          setTamano(tamano + 5);
          contadorPlanetas++;  // Incrementa el contador de planetas comidos
          estaInmune = true;
          delay(200);
          estaInmune = false;
        }
      }
    }
  }
  
  // Genera partículas en la posición indicada; se agregan a la lista global "particulas"
  public void generarParticulas(float px, float py) {
    for (int i = 0; i < 15; i++) {
      particulas.add(new Particula(px, py, color(255, 150, 0)));
    }
  }
}
