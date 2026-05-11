int filas = 20;
int columnas = 20;

float anchoCelda;
float altoCelda;

float distancias[][] = new float[filas][columnas];

void setup(){
  size(800, 600);
 
  anchoCelda = width / columnas;
  altoCelda = height / filas;
}

void draw(){
  background(0);
 
  calcularDistancias();
  dibujarGrilla();
}

void calcularDistancias(){
 
  for(int i = 0; i < filas; i++){
    for(int j = 0; j < columnas; j++){

      float x = j * anchoCelda + anchoCelda/2;
      float y = i * altoCelda + altoCelda/2;
      float d = dist(x, y, mouseX, mouseY);
     
      distancias[i][j] = d;
    }
  }
}

void dibujarGrilla(){
 
  float distanciaMax = dist(0, 0, width, height);
 
  for(int i = 0; i < filas; i++){
    for(int j = 0; j < columnas; j++){
     
      float gris = map(distancias[i][j], 0, distanciaMax, 255, 0);
     
      fill(gris);
     
      rect(j * anchoCelda, i * altoCelda, anchoCelda, altoCelda);
    }
  }
}
