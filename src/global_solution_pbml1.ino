/*
  ============================================================
  COMANDOS VIA MONITOR SERIAL:

    U -> Move articulacao para CIMA
    D -> Move articulacao para BAIXO
    O -> ABRE a garra
    C -> FECHA a garra (captura)
    R -> RESET posicao inicial

  ============================================================
*/

#include <Servo.h>

// ============================================================
// PINOS
// ============================================================

const int PINO_SERVO1 = 9;   // Articulacao principal
const int PINO_SERVO2 = 10;  // Garra
const int PINO_LED    = 7;   // LED de status

Servo servo1;
Servo servo2;

// ============================================================
// POSICOES INICIAIS
// ============================================================

int angulo1 = 90;
int angulo2 = 90;

// ============================================================
// LIMITES E CONFIGURACOES
// ============================================================

const int ANGULO_MIN = 0;
const int ANGULO_MAX = 180;
const int PASSO = 15;

// ============================================================
// POSICOES DA GARRA
// ============================================================

const int GARRA_ABERTA  = 120;
const int GARRA_FECHADA = 30;


void setup() {

  Serial.begin(9600);

  // Conecta os servos
  servo1.attach(PINO_SERVO1);
  servo2.attach(PINO_SERVO2);

  // Configura LED
  pinMode(PINO_LED, OUTPUT);

  // Posicao inicial
  servo1.write(angulo1);
  servo2.write(angulo2);

  // Pisca LED indicando inicializacao
  piscarLED(3);

  // Menu inicial
  Serial.println("============================================");
  Serial.println("   BRACO ROBOTICO - SISTEMA INICIADO");
  Serial.println("============================================");
  Serial.println(" U = Articulacao CIMA");
  Serial.println(" D = Articulacao BAIXO");
  Serial.println(" O = Garra ABRIR");
  Serial.println(" C = Garra FECHAR");
  Serial.println(" R = RESET posicao inicial");
  Serial.println("============================================");
  Serial.println("Aguardando comando...");
}


void loop() {

  if (Serial.available() > 0) {

    char comando = Serial.read();

    if (comando == '\n' || comando == '\r' || comando == ' ') {
      return;
    }

    // Aceita letras minusculas
    comando = toupper(comando);

    // Liga LED durante operacao
    digitalWrite(PINO_LED, HIGH);

    switch (comando) {


      case 'U':

        angulo1 = constrain(
          angulo1 + PASSO,
          ANGULO_MIN,
          ANGULO_MAX
        );

        servo1.write(angulo1);

        Serial.print("[U] Articulacao subindo - ");
        Serial.print(angulo1);
        Serial.println(" graus");

        break;


      case 'D':

        angulo1 = constrain(
          angulo1 - PASSO,
          ANGULO_MIN,
          ANGULO_MAX
        );

        servo1.write(angulo1);

        Serial.print("[D] Articulacao descendo - ");
        Serial.print(angulo1);
        Serial.println(" graus");

        break;


      case 'O':

        angulo2 = GARRA_ABERTA;

        servo2.write(angulo2);

        Serial.println("[O] Garra ABERTA - pronta para captura");

        break;


      case 'C':

        angulo2 = GARRA_FECHADA;

        servo2.write(angulo2);

        Serial.println("[C] Garra FECHADA - amostra capturada");

        break;


      case 'R':

        angulo1 = 90;
        angulo2 = 90;

        servo1.write(angulo1);
        servo2.write(angulo2);

        piscarLED(2);

        Serial.println("[R] RESET -> posicao inicial restaurada");

        break;

      // ======================================================
      // COMANDO INVALIDO
      // ======================================================

      default:

        Serial.print("[?] Comando invalido: ");
        Serial.println(comando);

        Serial.println("Use apenas: U D O C R");

        digitalWrite(PINO_LED, LOW);

        return;
    }

    // Tempo para servo mover
    delay(300);

    // Desliga LED
    digitalWrite(PINO_LED, LOW);
  }
}

// ============================================================
// FUNCAO AUXILIAR -> PISCAR LED
// ============================================================

void piscarLED(int vezes) {

  for (int i = 0; i < vezes; i++) {

    digitalWrite(PINO_LED, HIGH);
    delay(200);

    digitalWrite(PINO_LED, LOW);
    delay(200);
  }
}