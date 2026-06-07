fn = 60; // Resolução das curvas

// --- DIMENSÕES SERVO SG90 ---
servo_largura = 12.5;       
servo_comprimento = 22.5;   
servo_altura = 22.8;        
servo_offset_eixo = 5.75;   

// --- COORDENADAS DOS EIXOS FIXOS NA BASE ---
distancia_eixos = 24.0;     
gear_y = 12.0;              

// Eixos das Engrenagens
pivote_eng_esq = [-distancia_eixos/2, gear_y]; // [-12, 12]
pivote_eng_dir = [distancia_eixos/2, gear_y];  // [12, 12]

// Eixos dos Links Paralelos afastados da engrenagem e perto do fim da base
pivote_link_esq = [-6.0, -12.0]; 
pivote_link_dir = [6.0, -12.0];  

// --- CÁLCULO AUTOMÁTICO DO CORTE DO SERVO ---
servo_x_centro = pivote_eng_esq[0]; 
servo_y_centro = pivote_eng_esq[1] - ((servo_comprimento / 2) - servo_offset_eixo);

// --- PARÂMETROS DOS BRAÇOS E LINKS ---
espessura_pecas = 4.0;
diametro_pinos = 3.0;       
comprimento_braco = 35.0;   
comprimento_link = 35.0;    

// =================================================================
// MÓDULOS DO PROJETO
// =================================================================

module base_suporte() {
    difference() {
        union() {
            // Base horizontal inferior
            translate([0, 8, -espessura_pecas/2]) cube([56, 54, espessura_pecas], center = true);
                       
            hull() {
                translate([0, 32, 4]) cube([56, 6, 12], center = true);
                translate([-22, 32, 22]) rotate([90, 0, 0]) cylinder(h=6, r=6, center=true);
                translate([22, 32, 22]) rotate([90, 0, 0]) cylinder(h=6, r=6, center=true);
            }
            
            // Saliências dos pinos inferiores
            translate([pivote_link_esq[0], pivote_link_esq[1], 0]) cylinder(h=2, r=4.5);
            translate([pivote_link_dir[0], pivote_link_dir[1], 0]) cylinder(h=2, r=4.5);
        }
        
        // Corte do Servo
        translate([servo_x_centro, servo_y_centro, -espessura_pecas])
            cube([servo_largura, servo_comprimento, espessura_pecas*3], center = true);
        
        // Furos de fixação do servo
        translate([servo_x_centro, servo_y_centro + 14, -10]) cylinder(h=20, r=1.0);
        translate([servo_x_centro, servo_y_centro - 14, -10]) cylinder(h=20, r=1.0);
        
        // Furos dos eixos principais
        translate([pivote_eng_dir[0], pivote_eng_dir[1], -10]) cylinder(h=20, r=diametro_pinos/2);
        translate([pivote_link_esq[0], pivote_link_esq[1], -10]) cylinder(h=20, r=diametro_pinos/2);
        translate([pivote_link_dir[0], pivote_link_dir[1], -10]) cylinder(h=20, r=diametro_pinos/2);
        
        // Furos estruturais no painel traseiro estilizado
        translate([0, 32, 16]) rotate([90,0,0]) cylinder(h=15, r=3.5, center=true);
        translate([-16, 32, 16]) rotate([90,0,0]) cylinder(h=15, r=2.5, center=true);
        translate([16, 32, 16]) rotate([90,0,0]) cylinder(h=15, r=2.5, center=true);
    }
}

module engrenagem_braco() {
    difference() {
        union() {
            cylinder(h = espessura_pecas, r = distancia_eixos/2);
            translate([0, -comprimento_braco/2, espessura_pecas/2])
                cube([6, comprimento_braco, espessura_pecas], center = true);
            translate([0, -comprimento_braco, 0]) cylinder(h = espessura_pecas, r = 4.5);
        }
        translate([0, 0, -1]) cylinder(h = espessura_pecas+2, r = diametro_pinos/2);
        translate([0, -comprimento_braco, -1]) cylinder(h = espessura_pecas+2, r = diametro_pinos/2);
        
        for(a = [-50:12:50]) {
            rotate([0, 0, a]) translate([distancia_eixos/2, 0, -1]) 
                cylinder(h = espessura_pecas+2, r = 1.1, $fn=4);
        }
    }
}

module link_paralelo() {
    difference() {
        union() {
            translate([0, -comprimento_link/2, espessura_pecas/2])
                cube([5, comprimento_link, espessura_pecas], center = true);
            cylinder(h = espessura_pecas, r = 4);
            translate([0, -comprimento_link, 0]) cylinder(h = espessura_pecas, r = 4);
        }
        translate([0, 0, -1]) cylinder(h = espessura_pecas+2, r = diametro_pinos/2);
        translate([0, -comprimento_link, -1]) cylinder(h = espessura_pecas+2, r = diametro_pinos/2);
    }
}

// GRIP
module dedo_garra(inverter = false) {
    dx = (inverter) ? (pivote_link_dir[0] - pivote_eng_dir[0]) : (pivote_link_esq[0] - pivote_eng_esq[0]);
    dy = (inverter) ? (pivote_link_dir[1] - pivote_eng_dir[1]) : (pivote_link_esq[1] - pivote_eng_esq[1]);
    
    difference() {
        union() {
            // Estrutura principal entre articulações
            hull() {
                cylinder(h = espessura_pecas, r = 5.5);
                translate([dx, dy, 0]) cylinder(h = espessura_pecas, r = 5.5);
            }
            // Extensão reta e limpa para o bloco de grip
            hull() {
                translate([dx, dy, 0]) cylinder(h = espessura_pecas, r = 5.5);
                translate([dx, dy - 26, 0]) cylinder(h = espessura_pecas, r = 5.5);
            }
        }
        
        // Furos de articulação
        translate([0, 0, -1]) cylinder(h = espessura_pecas+2, r = diametro_pinos/2);
        translate([dx, dy, -1]) cylinder(h = espessura_pecas+2, r = diametro_pinos/2);
        
        // Dentes internos retos (Grip limpo e funcional)
        for(i = [dy - 24 : 3.5 : dy - 4]) {
            if (inverter) {
                // Lado direito: dentes cortam a face interna esquerda do bloco
                translate([dx - 5.5, i, -1]) cube([2.5, 1.8, espessura_pecas+2]);
            } else {
                // Lado esquerdo: dentes cortam a face interna direita do bloco
                translate([dx + 3.0, i, -1]) cube([2.5, 1.8, espessura_pecas+2]);
            }
        }
    }
}

// =================================================================
// MONTAGEM FINAL E SIMULAÇÃO DE MOVIMENTO
// =================================================================

angulo_abertura = 16; 

// 1. Base Estática
color("DimGray") base_suporte();

// 2. LADO ESQUERDO DO MECANISMO
translate([pivote_eng_esq[0], pivote_eng_esq[1], 0]) rotate([0, 0, -angulo_abertura]) {
    color("MediumSeaGreen") engrenagem_braco();
}
translate([pivote_link_esq[0], pivote_link_esq[1], 0]) rotate([0, 0, -angulo_abertura]) {
    color("LimeGreen") link_paralelo();
}
translate([pivote_eng_esq[0], pivote_eng_esq[1], espessura_pecas]) 
    rotate([0, 0, -angulo_abertura]) 
    translate([0, -comprimento_braco, 0]) 
    rotate([0, 0, angulo_abertura]) 
    color("ForestGreen") dedo_garra(false);


// 3. LADO DIREITO DO MECANISMO
translate([pivote_eng_dir[0], pivote_eng_dir[1], 0]) rotate([0, 0, angulo_abertura]) {
    scale([-1, 1, 1]) color("MediumSeaGreen") engrenagem_braco(); 
}
translate([pivote_link_dir[0], pivote_link_dir[1], 0]) rotate([0, 0, angulo_abertura]) {
    scale([-1, 1, 1]) color("LimeGreen") link_paralelo();
}
translate([pivote_eng_dir[0], pivote_eng_dir[1], espessura_pecas]) 
    rotate([0, 0, angulo_abertura]) 
    translate([0, -comprimento_braco, 0]) 
    rotate([0, 0, -angulo_abertura]) 
    color("ForestGreen") dedo_garra(true); 


// =================================================================
// PECAS DESMONTADAS
// =================================================================

// Distancia lateral da vista desmontada
offset_explodido = 110;

translate([offset_explodido, 0, 0]) {

    // 1. BASE
    color("DimGray")
        base_suporte();

    // 2. ENGRENAGENS
    translate([-45, -35, 0])
        color("MediumSeaGreen")
            engrenagem_braco();

    translate([45, -35, 0])
        scale([-1,1,1])
            color("MediumSeaGreen")
                engrenagem_braco();

    // 3. LINKS PARALELOS
    translate([-15, -45, 0])
        color("LimeGreen")
            link_paralelo();

    translate([15, -45, 0])
        scale([-1,1,1])
            color("LimeGreen")
                link_paralelo();

    // 4. DEDOS / GRIP
    translate([-30, -90, 0])
        color("ForestGreen")
            dedo_garra(false);

    translate([30, -90, 0])
        color("ForestGreen")
            dedo_garra(true);
}