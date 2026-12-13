// Autómata de Halloween — 3 figuras movidas por excéntricas en un eje hexagonal con motor 28BYJ-48
//
// MODO = "montaje"   -> vista del conjunto (Ver > Animar con FPS 10, Pasos 36 para verlo bailar)
// MODO = "imprimir"  -> piezas del mecanismo colocadas para imprimir
// MODO = "caja"      -> caja con ventana para el PIR y hueco para el USB-C (imprimir boca arriba)
// MODO = "tapa"      -> tapa con los agujeros de las varillas y de los cables
// MODO = "plantilla" -> plantilla 2D de la tapa (por si prefieres hacerla en DM)
// MODO = "prueba_usb" -> trozo de pared con el hueco del USB-C, para probar antes de la caja
// MODO = "eje" | "excentrica" | "arandela" | "biela" | "paleta" | "peana" | "acople" | "soporte" | "tapa_soporte" | "casquillo" | "soporte_motor" -> pieza suelta
//
// Piezas a imprimir: 1 eje, 3 excéntricas, 3 arandelas, 3 bielas, 3 paletas, 2 soportes, 1 soporte de motor, 1 acople,
//                    1 caja y 1 tapa (caben enteras en una cama de 260x260)
// Tornillería: 2 tornillos M3/M4 para el motor, 6 tornillos M2 x 6 avellanados de rosca chapa (arandelas),
//              6 tornillos M3x8 avellanados (rosca chapa) desde debajo de la caja para los soportes,
//              2 tornillos M2 de rosca chapa para la placa del PIR,
//              10 tornillos de rosca chapa M3 / 2,9 x 10 y 2 de M2 x 8 para las placas electrónicas.
// Sonido: módulo grabador de voz (30/120 s) + altavoz 8 ohm 2 W tras la rejilla frontal.

MODO = "montaje";
$fn = 48;

// ---------- Parámetros generales ----------
separacion     = 65;   // distancia entre figuras
x_primera      = 40;   // 1ª manivela, medida desde la cara de la placa del motor
altura_eje     = 30;   // del suelo de la caja al eje
altura_tapa    = 90;   // del suelo a la cara INFERIOR de la tapa
grosor_tapa    = 3;
radio_manivela = 8;    // sube y baja ±8 mm
holgura        = 0.3;

// Eje hexagonal (imprime tumbado sobre una cara plana)
hex_ec     = 8;        // medida entre caras
inicio_eje = 13;       // x donde empieza (metido dentro del acople)
largo_eje  = 200;

// Motor 28BYJ-48
m_offset_eje = 8;      // el eje está desplazado 8 mm del centro del cuerpo
m_tabs       = 35;     // distancia entre agujeros de fijación
m_tab_d      = 4.2;
m_boss_d     = 10;     // agujero para el resalte del eje
m_eje_d      = 5;
m_eje_planos = 3;

// Excéntrica: disco descentrado radio_manivela respecto al eje. El eje queda DENTRO del disco,
// así que la biela (un collar alrededor del disco) da vueltas completas sin tocar el eje.
exc_d         = 29;    // disco por el que corre el collar de la biela
exc_reborde_d = 34;    // rebordes que impiden que el collar se salga
exc_reborde_t = 1.5;
juego         = 0.6;   // holgura axial del collar entre rebordes
exc_t         = biela_grueso_def() + juego;
collar_holgura = 0.6;  // holgura radial collar-disco
collar_pared   = 2.5;
function biela_grueso_def() = 4;
// Unión arandela-excéntrica: 2 tornillos M2 x 6 de rosca chapa, por fuera del eje y dentro del disco
exc_torn = [[radio_manivela, 9], [radio_manivela, -9]];

// Biela
biela_ancho  = 5;      // dirección delante-detrás
biela_grueso = biela_grueso_def();   // dirección del eje
biela_l      = 85;     // del centro de la excéntrica a la punta

// Paleta donde se pega la figura (por detrás)
paleta_w = 28; paleta_h = 30; paleta_t = 2.5;
encaje   = 12;

// Peana de pincho (Navidad y figuras blandas de fieltro/relleno): la figura se pincha por debajo
peana_d  = 34;     // disco de apoyo
peana_t  = 2.5;
pincho_l = 22;     // largo del pincho (que no asome por la figura)
pincho_d = 4;

// Tapa
tapa_x0 = -28; tapa_x1 = 218; tapa_fondo = 96;   // interior de la caja
agujero_varilla = 9;
agujero_cable   = 5;
cable_dy        = 11;  // agujero del cable, por detrás de la varilla

// ---------- Caja ----------
pared        = 2.4;
suelo        = 2.4;
holgura_tapa = 0.4;
repisa       = 3;      // apoyo interior de la tapa (con chaflán a 45°, imprime sin soportes)

// Sensor PIR HC-SR501 en la pared frontal
pir_x         = (tapa_x0 + tapa_x1) / 2;
pir_z         = 60;
pir_lente_d   = 23.5;
pir_tornillos = 28;    // separación entre los agujeros de la placa
pir_sep       = 4;     // distancia de la placa a la pared (ajusta según la base de la lente)

// Conector USB-C de panel en la pared derecha: cuerpo medido 12 x 5 mm (+0,4 de holgura).
// Se mete desde fuera; el frontal más ancho hace de tope y las pestañas enganchan por dentro.
usb_w     = 12.4;      // ancho del hueco
usb_h     = 5.4;       // alto del hueco
usb_y     = 25;        // hacia atrás desde el centro
usb_z     = 14;        // altura sobre el suelo
usb_pared = 1.6;       // pared adelgazada alrededor para que encajen las pestañas

// Altavoz 8 ohm 2 W en la pared frontal, a la derecha del PIR  (MEDIR el diámetro y ajustar)
alt_d     = 30;        // diámetro exterior del altavoz (medido)
alt_x     = pir_x + 55;
alt_z     = 55;
alt_aro_h = 3;         // aro interior donde se apoya y se pega el altavoz
alt_rejilla_d = 2.5;   // agujeros de la rejilla

// Placas electrónicas: van de pie, atornilladas a la pared TRASERA con columnas
// (el Uno no cabe tumbado entre el mecanismo y la pared). Componentes mirando hacia dentro.
// Formato: [nombre, x del borde izquierdo, z del borde inferior, ancho, alto, [agujeros [u, v] desde la esquina inferior izquierda], piloto opcional]
// Vistas desde dentro de la caja: u hacia la derecha, v hacia arriba.
columna_l  = 6;        // separación placa-pared (deja sitio a las soldaduras de la cara trasera)
columna_d  = 6;
columna_pilot = 2.5;   // agujero piloto para tornillo de rosca chapa M3 / 2,9
placas = [
    // Arduino Uno R3: medidas oficiales (conector USB y jack a la izquierda)
    ["Arduino Uno", 25, 14, 68.6, 53.3, [[14.0, 2.5], [15.3, 50.7], [66.1, 7.6], [66.1, 35.5]]],
    // ULN2003: agujeros a 27 x 30 mm (medido), de pie con el lado de 30 en vertical
    ["ULN2003",     104, 28, 32, 35, [[2.5, 2.5], [29.5, 2.5], [2.5, 32.5], [29.5, 32.5]]],
    // Módulo de sonido: placa 28 x 30, agujeros a 25 x 5 mm (medido). Vista por los componentes:
    // el de la izquierda abajo en la esquina, el de la derecha 5 mm más alto. Agujeros pequeños -> tornillo M2.
    ["Sonido",      145, 30, 28, 30, [[1.5, 2.5], [26.5, 7.5]], 1.7],
    // Placa perforada con transistor y resistencia (A MEDIR / cortar a 30 x 20)
    ["Transistor",  183, 45, 30, 20, [[2.5, 2.5], [27.5, 17.5]]]
];

function hex_ac(ec) = ec / cos(30);
// Posición de cada excéntrica (y de su agujero en la tapa). Versión 2: la 1ª se desplaza 15 mm y la 2ª
// 7,5 mm hacia el motor para separar más las figuras (queda 72,5 mm entre centros).
desplaz_figuras = [-15, -7.5, 0];
function x_manivela(i) = x_primera + i * separacion + desplaz_figuras[i];
function x_varilla(i)  = x_manivela(i) + exc_reborde_t + juego / 2 + biela_grueso / 2;
x_soportes = [72.5, 195];   // fijos: coinciden con los agujeros del suelo de la caja ya impresa

echo(str("Caja exterior: ", tapa_x1 - tapa_x0 + 2 * pared, " x ", tapa_fondo + 2 * pared, " x ", altura_tapa + grosor_tapa + suelo, " mm"));
for (i = [0:2]) echo(str("Agujero varilla ", i + 1, ": x = ", x_varilla(i) - tapa_x0, " mm desde el borde izquierdo de la tapa, centrado en fondo"));

// ---------- Piezas ----------

module eje_hex() {
    // con la cara plana hacia abajo; eje a lo largo de X
    rotate([0, 90, 0]) rotate([0, 0, 30]) cylinder(d = hex_ac(hex_ec), h = largo_eje, $fn = 6);
}

module agujero_hex(h) {
    rotate([0, 0, 30]) cylinder(d = hex_ac(hex_ec + holgura), h = h, $fn = 6);
}

module excentrica() {
    // Reborde + disco, con el agujero hexagonal del eje descentrado radio_manivela.
    // Las tres son iguales: al montarlas, gira cada una dos caras del hexágono (120°).
    difference() {
        translate([radio_manivela, 0, 0]) {
            cylinder(d = exc_reborde_d, h = exc_reborde_t);
            cylinder(d = exc_d, h = exc_reborde_t + exc_t);
        }
        translate([0, 0, -1]) agujero_hex(exc_reborde_t + exc_t + 2);
        // pilotos para los tornillos de la arandela (no atraviesan el reborde)
        for (t = exc_torn) translate([t[0], t[1], exc_reborde_t]) cylinder(d = 1.7, h = exc_t + 1, $fn = 16);
    }
}

module arandela() {
    // Segundo reborde: se mete en el eje después de la biela, con el mismo contorno que la excéntrica
    difference() {
        translate([radio_manivela, 0, 0]) cylinder(d = exc_reborde_d, h = exc_reborde_t);
        translate([0, 0, -1]) agujero_hex(exc_reborde_t + 2);
        // pasantes avellanados para los tornillos M2 (el avellanado mira hacia fuera, contra la cama al imprimir)
        for (t = exc_torn) translate([t[0], t[1], -1]) {
            cylinder(d = 2.4, h = exc_reborde_t + 2, $fn = 16);
            cylinder(d1 = 4.6, d2 = 2.4, h = 2.1, $fn = 24);
        }
    }
}

module biela() {
    ci = exc_d + 2 * collar_holgura;
    difference() {
        union() {
            cylinder(d = ci + 2 * collar_pared, h = biela_grueso);
            translate([-biela_ancho / 2, 0, 0]) cube([biela_ancho, biela_l, biela_grueso]);
        }
        translate([0, 0, -1]) cylinder(d = ci, h = biela_grueso + 2);
    }
}

module peana() {
    // Se imprime tal cual: encaje contra la cama, cono a 45° bajo el disco (sin soportes) y pincho hacia arriba.
    // Las púas son más anchas por abajo: entran al pinchar la figura y frenan al tirar de ella.
    hx = biela_grueso + 0.4;
    hy = biela_ancho + 0.4;
    col = [hx + 4, hy + 4];
    zd = encaje + 2;                  // cara inferior del disco
    r0 = max(col) / 2;
    difference() {
        union() {
            translate([-col[0] / 2, -col[1] / 2, 0]) cube([col[0], col[1], zd]);
            translate([0, 0, zd - (peana_d / 2 - r0)]) cylinder(r1 = r0, r2 = peana_d / 2, h = peana_d / 2 - r0);
            translate([0, 0, zd]) cylinder(d = peana_d, h = peana_t);
            translate([0, 0, zd + peana_t]) {
                cylinder(d1 = pincho_d, d2 = 1.8, h = pincho_l, $fn = 24);
                for (z = [5, 10, 15]) translate([0, 0, z]) cylinder(d1 = pincho_d + 1.2 - z * 0.08, d2 = 1.8, h = 3, $fn = 24);
            }
        }
        translate([-hx / 2, -hy / 2, -1]) cube([hx, hy, encaje + 1]);
    }
}

module paleta() {
    // Se imprime con la cara de pegar la figura contra la cama
    hx = biela_grueso + 0.4;
    hz = biela_ancho + 0.4;
    difference() {
        union() {
            translate([-paleta_w / 2, 0, 0]) cube([paleta_w, paleta_h, paleta_t]);
            translate([-(hx + 4) / 2, -encaje, 0]) cube([hx + 4, encaje + 6, hz + 3]);
        }
        translate([-hx / 2, -encaje - 1, 1.5]) cube([hx, encaje + 1, hz]);
    }
}

module acople() {
    difference() {
        cylinder(d = 16, h = 22);
        // lado del motor: eje de 5 mm con dos planos
        translate([0, 0, -1]) intersection() {
            cylinder(d = m_eje_d + 0.3, h = 9);
            cube([m_eje_planos + 0.3, 10, 20], center = true);
        }
        // lado del eje hexagonal
        translate([0, 0, 12]) agujero_hex(11);
    }
}

// ---------- Soportes del eje con casquillo ----------
// El eje hexagonal gira dentro de un casquillo (hexagonal por dentro, redondo por fuera) que a su
// vez gira en un alojamiento redondo: roce redondo contra redondo, sin golpes de las esquinas.
// Soporte abierto por arriba + tapa atornillada y casquillo partido en dos mitades, para poder
// montarlo con las excéntricas ya pegadas al eje.
soporte_t      = 8;      // grueso del soporte en la dirección del eje
soporte_y      = 15;     // medio ancho de la columna y la tapa
casq_d         = 14;     // diámetro exterior del casquillo
casq_holgura   = 0.4;    // holgura diametral casquillo-alojamiento
casq_reborde_d = 18;
casq_reborde_t = 1.5;
casq_juego     = 0.3;    // juego axial total
casq_l         = soporte_t + casq_juego;
tapa_torn_y    = 11;     // tornillos de la tapa (rosca chapa 2,9 x 10)

module soporte() {
    st = soporte_t;
    difference() {
        union() {
            translate([-st / 2, -soporte_y, 0]) cube([st, 2 * soporte_y, altura_eje]);
            translate([-10, -17, 0]) cube([20, 34, 3]);
        }
        // media cuna del casquillo (abierta por arriba)
        translate([-st / 2 - 1, 0, altura_eje]) rotate([0, 90, 0]) cylinder(d = casq_d + casq_holgura, h = st + 2);
        // pilotos para los tornillos de la tapa
        for (y = [-tapa_torn_y, tapa_torn_y]) translate([0, y, altura_eje - 12]) cylinder(d = 2.5, h = 13, $fn = 16);
        // pilotos para los tornillos del suelo
        for (y = [-13, 13]) translate([0, y, -1]) cylinder(d = 2.6, h = 5);
    }
}

module tapa_soporte() {
    // En posición de montaje (de altura_eje hacia arriba)
    st = soporte_t;
    h = casq_d / 2 + casq_holgura / 2 + 3;
    difference() {
        translate([-st / 2, -soporte_y, altura_eje]) cube([st, 2 * soporte_y, h]);
        translate([-st / 2 - 1, 0, altura_eje]) rotate([0, 90, 0]) cylinder(d = casq_d + casq_holgura, h = st + 2);
        for (y = [-tapa_torn_y, tapa_torn_y]) {
            translate([0, y, altura_eje - 1]) cylinder(d = 3.2, h = h + 2, $fn = 16);
            translate([0, y, altura_eje + 3]) cylinder(d = 6, h = h, $fn = 24);   // cabeza embutida
        }
    }
}

module casquillo_entero() {
    // Eje a lo largo de Z: reborde, manguito, reborde
    difference() {
        union() {
            cylinder(d = casq_reborde_d, h = casq_reborde_t);
            cylinder(d = casq_d, h = 2 * casq_reborde_t + casq_l);
            translate([0, 0, casq_reborde_t + casq_l]) cylinder(d = casq_reborde_d, h = casq_reborde_t);
        }
        translate([0, 0, -1]) agujero_hex(2 * casq_reborde_t + casq_l + 2);
    }
}

module medio_casquillo() {
    // Mitad para imprimir: la cara de corte contra la cama
    rotate([90, 0, 0]) intersection() {
        casquillo_entero();
        translate([-20, 0, -1]) cube([40, 20, 40]);
    }
}

module soporte_motor() {
    // Placa vertical: el motor va atornillado por detrás (x < -3), el eje sale hacia +X
    zc = altura_eje - m_offset_eje;
    difference() {
        union() {
            translate([-3, -25, 0]) cube([3, 50, altura_eje + 12]);
            translate([-3, -25, 0]) cube([22, 50, 3]);
            for (y = [-25, 22]) hull() {
                translate([-3, y, 0]) cube([3, 3, 25]);
                translate([-3, y, 0]) cube([18, 3, 3]);
            }
        }
        translate([-4, 0, altura_eje]) rotate([0, 90, 0]) cylinder(d = m_boss_d, h = 5);
        for (y = [-m_tabs / 2, m_tabs / 2])
            translate([-4, y, zc]) rotate([0, 90, 0]) cylinder(d = m_tab_d, h = 5);
        for (y = [-12, 12]) translate([11, y, -1]) cylinder(d = 2.6, h = 5);
    }
}

module tapa_2d() {
    difference() {
        translate([tapa_x0 + holgura_tapa / 2, -tapa_fondo / 2 + holgura_tapa / 2])
            square([tapa_x1 - tapa_x0 - holgura_tapa, tapa_fondo - holgura_tapa]);
        // muesca para levantar la tapa con el dedo
        translate([tapa_x1 - 20, tapa_fondo / 2]) circle(d = 14);
        for (i = [0:2]) {
            translate([x_varilla(i), 0]) circle(d = agujero_varilla);
            translate([x_varilla(i), cable_dy]) circle(d = agujero_cable);
        }
    }
}

module tapa() {
    linear_extrude(grosor_tapa) tapa_2d();
}

function puntos_suelo() = concat(
    [[11, -12], [11, 12]],
    [for (x = x_soportes, y = [-13, 13]) [x, y]]
);

module repisas() {
    yi = tapa_fondo / 2;
    L = tapa_x1 - tapa_x0;
    z1 = altura_tapa;
    for (s = [-1, 1]) hull() {
        translate([tapa_x0, s > 0 ? yi - 0.01 : -yi, z1 - repisa]) cube([L, 0.01, repisa]);
        translate([tapa_x0, s > 0 ? yi - repisa : -yi, z1 - 0.01]) cube([L, repisa, 0.01]);
    }
    for (s = [-1, 1]) hull() {
        translate([s > 0 ? tapa_x1 - 0.01 : tapa_x0, -yi, z1 - repisa]) cube([0.01, 2 * yi, repisa]);
        translate([s > 0 ? tapa_x1 - repisa : tapa_x0, -yi, z1 - 0.01]) cube([repisa, 2 * yi, 0.01]);
    }
}

// Columna horizontal con barbilla a 45° por debajo para imprimir la caja de pie sin soportes
module columna() {
    hull() {
        rotate([90, 0, 0]) cylinder(d = columna_d, h = columna_l);
        translate([0, -0.01, -columna_l]) rotate([90, 0, 0]) cylinder(d = columna_d, h = 0.01);
    }
}

module columnas_placas() {
    for (pl = placas, h = pl[5])
        translate([pl[1] + h[0], tapa_fondo / 2, pl[2] + h[1]]) columna();
}

module pilotos_placas() {
    for (pl = placas, h = pl[5])
        translate([pl[1] + h[0], tapa_fondo / 2 + 1, pl[2] + h[1]])
            rotate([90, 0, 0]) cylinder(d = len(pl) > 6 ? pl[6] : columna_pilot, h = columna_l + 2, $fn = 16);
}

module placas_fantasma() {
    for (pl = placas)
        translate([pl[1], tapa_fondo / 2 - columna_l - 1.6, pl[2]]) cube([pl[3], 1.6, pl[4]]);
}

module caja() {
    yi = tapa_fondo / 2;
    h = altura_tapa + grosor_tapa;
    difference() {
        union() {
            difference() {
                translate([tapa_x0 - pared, -yi - pared, -suelo])
                    cube([tapa_x1 - tapa_x0 + 2 * pared, 2 * yi + 2 * pared, h + suelo]);
                translate([tapa_x0, -yi, 0]) cube([tapa_x1 - tapa_x0, 2 * yi, h + 1]);
            }
            repisas();
            columnas_placas();
            // aro para centrar el altavoz (se pega con unos puntos de termocola)
            translate([alt_x, -tapa_fondo / 2, alt_z]) rotate([-90, 0, 0])
                difference() { cylinder(d = alt_d + 4, h = alt_aro_h); translate([0, 0, -1]) cylinder(d = alt_d + 0.6, h = alt_aro_h + 2); }
            // postes para la placa del PIR
            for (s = [-1, 1]) translate([pir_x + s * pir_tornillos / 2, -yi, pir_z])
                rotate([-90, 0, 0]) cylinder(d = 4, h = pir_sep);
        }
        pilotos_placas();
        // rejilla del altavoz: agujeros en anillos concéntricos
        for (rr = [0 : 4 : alt_d / 2 - 3], k = [0 : max(1, round(2 * PI * rr / 4.5)) - 1])
            let (a = 360 * k / max(1, round(2 * PI * rr / 4.5)))
            translate([alt_x + rr * cos(a), -tapa_fondo / 2 + 1, alt_z + rr * sin(a)])
                rotate([90, 0, 0]) cylinder(d = alt_rejilla_d, h = pared + 2, $fn = 16);
        // ventana de la lente del PIR
        translate([pir_x, -yi + 1, pir_z]) rotate([90, 0, 0]) cylinder(d = pir_lente_d, h = pared + 2);
        for (s = [-1, 1]) translate([pir_x + s * pir_tornillos / 2, -yi - 1, pir_z])
            rotate([-90, 0, 0]) cylinder(d = 1.6, h = pir_sep + 2);
        // USB-C: pared adelgazada por dentro + hueco ovalado
        translate([tapa_x1 - 1, usb_y - (usb_w + 8) / 2, usb_z - (usb_h + 8) / 2])
            cube([1 + pared - usb_pared, usb_w + 8, usb_h + 8]);
        hull() for (s = [-1, 1]) translate([tapa_x1 - 1, usb_y + s * (usb_w - usb_h) / 2, usb_z])
            rotate([0, 90, 0]) cylinder(d = usb_h, h = pared + 2);
        // agujeros avellanados en el suelo para atornillar soportes y motor desde abajo
        for (p = puntos_suelo()) translate([p[0], p[1], -suelo - 1]) {
            cylinder(d = 3.4, h = suelo + 2);
            cylinder(d1 = 7, d2 = 3.4, h = 2.8);
        }
    }
}

// ---------- Montaje animado ----------

module figura_en(i, ang) {
    phi = ang + i * 120;
    yp = radio_manivela * cos(phi);
    zp = altura_eje + radio_manivela * sin(phi);
    zh = altura_tapa + grosor_tapa / 2;
    theta = atan2(radio_manivela * cos(phi), zh - zp);
    xm = x_manivela(i);

    color("orange") translate([xm, 0, altura_eje]) rotate([phi + 90, 0, 0]) rotate([0, 90, 0]) excentrica();
    color("orange") translate([xm + exc_reborde_t + exc_t, 0, altura_eje]) rotate([phi + 90, 0, 0]) rotate([0, 90, 0]) arandela();
    translate([xm + exc_reborde_t + juego / 2, yp, zp]) rotate([theta, 0, 0]) rotate([90, 0, 90]) {
        color("silver") biela();
        color("white") translate([-(biela_ancho + 0.4) / 2 - 1.5, biela_l, biela_grueso / 2])
            rotate([0, 90, 0]) translate([0, 0, 0]) paleta();
    }
}

module montaje() {
    ang = $t * 360;
    color("SteelBlue") soporte_motor();
    color("DodgerBlue", 0.6) translate([-3 - 19, 0, altura_eje - m_offset_eje])
        rotate([0, 90, 0]) cylinder(d = 28, h = 19);
    color("gray") translate([1, 0, altura_eje]) rotate([0, 90, 0]) acople();
    color("gold") translate([inicio_eje, 0, altura_eje]) rotate([ang, 0, 0]) eje_hex();
    for (x = x_soportes) {
        color("SteelBlue") translate([x, 0, 0]) soporte();
        color("LightSteelBlue") translate([x, 0, 0]) tapa_soporte();
        color("white") translate([x - casq_l / 2 - casq_reborde_t, 0, altura_eje]) rotate([ang, 0, 0])
            rotate([0, 90, 0]) casquillo_entero();
    }
    for (i = [0:2]) figura_en(i, ang);
    color("DarkSlateGray", 0.35) translate([0, 0, altura_tapa]) tapa();
    color("Purple", 0.15) caja();
    color("ForestGreen", 0.7) placas_fantasma();
}

module imprimir() {
    translate([0, -10, 0]) translate([0, 0, hex_ec / 2]) eje_hex();
    for (i = [0:2]) translate([10 + i * 40, 20, 0]) excentrica();
    for (i = [0:2]) translate([10 + i * 40, 60, 0]) arandela();
    for (i = [0:2]) translate([145 + i * 39, 20, 0]) biela();
    for (i = [0:2]) translate([20 + i * 35, 100, 0]) paleta();
    translate([20, 150, 0]) acople();
    for (i = [0:1]) translate([60 + i * 32, 155, 0]) rotate([0, 0, 90]) soporte();
    for (i = [0:1]) translate([60 + i * 32, 200, soporte_t / 2]) rotate([0, 90, 0]) translate([0, 0, -altura_eje]) tapa_soporte();
    for (i = [0:3]) translate([130 + i * 22, 205, 0]) medio_casquillo();
    translate([165, 150, 0]) soporte_motor();
}

if (MODO == "montaje") montaje();
else if (MODO == "imprimir") imprimir();
else if (MODO == "eje") translate([0, 0, hex_ec / 2]) eje_hex();
else if (MODO == "excentrica") excentrica();
else if (MODO == "arandela") arandela();
else if (MODO == "biela") biela();
else if (MODO == "paleta") paleta();
else if (MODO == "peana") peana();
else if (MODO == "acople") acople();
else if (MODO == "soporte") soporte();
else if (MODO == "tapa_soporte")   // boca abajo: cara superior contra la cama
    translate([0, 0, casq_d / 2 + casq_holgura / 2 + 3]) rotate([180, 0, 0]) translate([0, 0, -altura_eje]) tapa_soporte();
else if (MODO == "casquillo") medio_casquillo();
else if (MODO == "soporte_motor") soporte_motor();
else if (MODO == "caja") caja();
else if (MODO == "prueba_usb")   // trozo de pared para probar el encaje del USB-C (imprimir tumbado)
    translate([0, 0, tapa_x1 + pared]) rotate([0, 90, 0])
        intersection() { caja(); translate([tapa_x1 - 4, usb_y - 15, usb_z - 12]) cube([4 + pared, 30, 24]); }
else if (MODO == "tapa") tapa();
else if (MODO == "plantilla") tapa_2d();
