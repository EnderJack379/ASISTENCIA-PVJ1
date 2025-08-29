/*
2) Implemente un programa en Processing donde un círculo pueda moverse con las teclas de
flecha.
• Debe haber varios objetos dispersos en la pantalla.
• Cuando el círculo controlado se acerque a ellos, estos deben cambiar de color a rojo.
• Determine si dos objetos en el lienzo están suficientemente cerca utilizando la función
dist(). Si la distancia es menor a un umbral determinado, debe ocurrir un evento visual
o interactivo."
• Crear el diagrama de clases correspondiente al ejercicio.
Para desarrollar el ejercicio, deberá aplicar los conceptos vistos en clase sobre Programación
Orientada a Objetos (POO), encapsulación, estructuras de control, y manipulación de atributos
y métodos.
*/

// Variables globales del juego
Jugador jugador;                      // Instancia del jugador
ArrayList<Objeto> objetos;            // Lista de objetos (planetas) en pantalla
ArrayList<Particula> particulas;      // Lista de partículas para efectos visuales
int numObjetos = 350;                  // Número de objetos a generar
float umbralDistancia = 42.5;           // Umbral base para detectar proximidad
int contadorPlanetas = 0;             // Contador de planetas "comidos"

// Paleta de colores para los objetos
color[] paletaColores = {
  #5100EA, #36029B, #51006A, #024D2C, 
  #793F09, #327E3F, #097479, #73760A, #797609
};

void setup() {
  size(800, 600);
  background(#15003E);
  smooth();  // Mejora la calidad gráfica suavizando los bordes

  // Inicialización del jugador y las listas
  jugador = new Jugador();
  particulas = new ArrayList<Particula>();
  objetos = new ArrayList<Objeto>();

  // Creación de objetos en posiciones aleatorias sin superposición
  for (int i = 0; i < numObjetos; i++) {
    float x, y;
    boolean posicionValida;
    
    do {
      posicionValida = true;
      x = random(width);
      y = random(height);
      
      // Verifica que el objeto nuevo no se superponga a ninguno ya creado
      for (Objeto obj : objetos) {
        if (dist(x, y, obj.getX(), obj.getY()) < 50) {
          posicionValida = false;
          break;
        }
      }
    } while (!posicionValida);
    
    // Se añade el objeto con un color aleatorio tomado de la paleta
    objetos.add(new Objeto(x, y, paletaColores[int(random(paletaColores.length))]));
  }
}

void draw() {
  background(#15003E);
  
  // Actualiza y dibuja al jugador
  jugador.mover();
  jugador.actualizar(objetos, umbralDistancia);
  jugador.dibujar();
  
  // Calcula el rango de proximidad dinámico basado en el tamaño del jugador.
  // Si el jugador crece, este rango se incrementa proporcionalmente.
  float rangoActual = umbralDistancia * (jugador.getTamano() / 30.0);
  
  // Actualiza y dibuja cada objeto
  for (int i = objetos.size() - 1; i >= 0; i--) {
    Objeto obj = objetos.get(i);
    if (obj.isVisible()) {
      // Se actualiza la proximidad en función del rango actual
      obj.estaCerca(jugador.getX(), jugador.getY(), rangoActual);
      obj.dibujar();
    } else {
      objetos.remove(i);
    }
  }
  
  // Actualiza y dibuja las partículas; elimina las que han "muerto"
  for (int i = particulas.size() - 1; i >= 0; i--) {
    Particula p = particulas.get(i);
    p.actualizar();
    p.dibujar();
    if (p.estaMuerta()) {
      particulas.remove(i);
    }
  }
  
  // Dibuja un círculo alrededor del jugador para visualizar el rango de proximidad
  noFill();
  stroke(200, 50);
  ellipse(jugador.getX(), jugador.getY(), rangoActual * 2, rangoActual * 2);
  
  // Dibuja el contador de planetas en la esquina superior izquierda
  fill(255);
  textSize(20);
  text("Planetas comidos: " + contadorPlanetas, 10, 30);
}

// Captura el estado de las teclas para notificar al jugador
void keyPressed() {
  if (keyCode == UP)    jugador.setArriba(true);
  if (keyCode == DOWN)  jugador.setAbajo(true);
  if (keyCode == LEFT)  jugador.setIzquierda(true);
  if (keyCode == RIGHT) jugador.setDerecha(true);
}

void keyReleased() {
  if (keyCode == UP)    jugador.setArriba(false);
  if (keyCode == DOWN)  jugador.setAbajo(false);
  if (keyCode == LEFT)  jugador.setIzquierda(false);
  if (keyCode == RIGHT) jugador.setDerecha(false);
}
