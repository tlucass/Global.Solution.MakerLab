# 🦾 Braço Robótico de Coleta de Amostras — Docking & Retrieval

> **Global Solution 2026 · 1º Semestre — FIAP**  
> Curso: Engenharia de Software · 4º Ano · Presencial  
> Disciplina: Project-Based Maker Lab
> Tema: Indústria Espacial — O Código que Move o Universo

<br>

## 👥 Integrantes

| Nome | RM |
|---|---|
| David Guilherme Barchin Denunci | RM 98603 |
| Fernando Popolili Lameira Pires | RM 99919 |
| Lucas Palamartschuk de Toledo | RM 97913 |
| Matheus Bastazini Zanardi | RM 98832 |
| Augusto Fisco Milreu | RM 98245 |

<br><br>

## Sobre o Projeto

Este projeto simula um **braço robótico de coleta de amostras** inspirado em manipuladores espaciais reais. O sistema é controlado via Monitor Serial do Arduino, permitindo que um operador mova a articulação principal e acione a garra para capturar objetos, simulando operações de *docking* e *retrieval* em ambiente de microgravidade.

O projeto é composto por três partes integradas:
- **Firmware Arduino** — controle via comandos seriais
- **Circuito simulado** — montado no Tinkercad com 2 servomotores e LED de status
- **Modelo 3D** — garra robótica com mecanismo de engrenagens, modelada no OpenSCAD

<br><br>

## 🔗 Acesso ao Simulador

O circuito completo está disponível publicamente no Tinkercad:

**[▶ Abrir simulação no Tinkercad](https://www.tinkercad.com/things/8sYEdPflhBR-global-solution-pbml/editel)**

> Para simular: clique em **"Iniciar Simulação"** e abra o **Monitor Serial** no painel inferior direito.

<br><br>


## ⚙️ Especificações Técnicas

### Componentes
| Componente | Quantidade |
|---|---|
| Arduino Uno | 1x |
| Servomotor SG90 (9g) | 2x |
| LED verde | 1x |
| Resistor 220Ω | 1x |
| Protoboard | 1x |
| Cabos jumper | — |

### Pinagem do Arduino
| Pino | Componente | Função |
|---|---|---|
| Pino 9 | Servo 1 | Articulação principal (Up/Down) |
| Pino 10 | Servo 2  | Garra (Open/Close) |
| Pino 7 | LED | Indicador de status |
| GND | Servo 1, Servo 2 e LED | Terra comum |

### Tensão configurada
A fonte de bancada foi configurada em 5V, tensão adequada para os servomotores SG90 e para o Arduino Uno. A utilização de uma fonte externa garante alimentação estável para os dois servomotores, evitando quedas de tensão e possíveis reinicializações do Arduino causadas pelo alto consumo de corrente dos motores. O LED de status utiliza resistor de 220Ω para limitar a corrente e proteger o componente.

<br><br>

## Guia de Operação

### Passo 1 — Abrir o Monitor Serial

**No Tinkercad:**
1. Clique em **"Iniciar Simulação"**
2. No painel inferior, clique em **"Monitor Serial"**




### Passo 2 — Comandos disponíveis

Ao iniciar, o sistema exibe o menu no Monitor Serial e aguarda comandos. Digite a letra correspondente e pressione **Enter**:

| Comando | Ação | Descrição |
|---|---|---|
| `U` | **Up** - Articulação SOBE | Move o braço 15° para cima. Pode ser repetido até 180°. |
| `D` | **Down** - Articulação DESCE | Move o braço 15° para baixo. Pode ser repetido até 0°. |
| `O` | **Open** - Garra ABRE | Abre a garra para a posição de captura (120°). |
| `C` | **Close** - Garra FECHA | Fecha a garra capturando a amostra (30°). |
| `R` | **Reset** - Posição inicial | Retorna ambos os servos para 90°. LED pisca 2x. |


### Passo 3 — Exemplo de captura

Sequência típica para capturar uma amostra em microgravidade:

```
1. Digite U  →  braço sobe em direção à amostra
2. Digite U  →  continua subindo para alcançar o objeto
3. Digite O  →  garra abre para se posicionar em volta da amostra
4. Digite C  →  garra fecha e captura a amostra  ✓
5. Digite D  →  braço desce com a amostra
6. Digite R  →  reset para posição inicial
```

> **LED de status:** acende durante cada operação e apaga ao concluir. Pisca 3x na inicialização e 2x no reset.

<br><br>

## 🖨️ Modelo 3D — Garra Robótica

### Software utilizado
O modelo 3D foi desenvolvido inteiramente no **OpenSCAD**. 

### Descrição do mecanismo
A garra foi projetada com base em manipuladores espaciais e utiliza um **mecanismo de engrenagens** para abertura e fechamento:

- **Base/suporte** — acomoda o servomotor SG90 com encaixe dimensional preciso (23 × 12.5 × 22.8mm)
- **Engrenagem com braço** — acoplada ao eixo do servo, transmite o movimento rotacional
- **Link paralelo** — garante movimento simétrico dos dois lados da garra
- **Dedos com serrilha** — superfície interna serrilhada para melhor grip na amostra

### Variáveis ajustáveis no código
O modelo é totalmente paramétrico. As principais variáveis para redimensionamento estão no topo do arquivo `.scad`:

```openscad
servo_largura     = 12.5;  // largura do corpo do servo
servo_comprimento = 22.5;  // comprimento do servo
distancia_eixos   = 24.0;  // distância entre pivôs das engrenagens
comprimento_braco = 35.0;  // comprimento do braço da engrenagem
comprimento_link  = 35.0;  // comprimento do link paralelo
espessura_pecas   = 4.0;   // espessura geral das peças
```

<br><br>

## 🌍 Conexão com ODS

Este projeto está alinhado ao **ODS 9 — Indústria, Inovação e Infraestrutura**, contribuindo com o desenvolvimento de tecnologias robóticas de baixo custo inspiradas em aplicações espaciais, com potencial de uso em ambientes remotos ou de difícil acesso.

