-- Datos iniciales cargados desde Plan de Mantención e Inventario General (tal cual)
begin;
insert into lugares (codigo,nombre,orden) values
('PAÑOL','Pañol',0),
('LEE',null,1),
('LPMB',null,2),
('LAC',null,3),
('LCEM',null,4),
('LAU',null,5),
('LUM',null,6),
('LEDM',null,7),
('LCP',null,8),
('TIC',null,9),
('TIED',null,10),
('PATIO DIDÁCTICO ER','Patio Didáctico ER',11) on conflict do nothing;
insert into activos (id,nombre,especificacion,codigo_peoplesoft,lugar,carrera_ar,carrera_en,carrera_me,asignaturas,frecuencia,prioridad,calibracion,frecuencia_calib,instructivo,cantidad_estandar,cantidad_necesaria,valor_unitario_uf,sin_recepcion,observaciones) values
('A-001','Access point industrial','Access point industrial. Adquisición de datos a través de medio cableado y transmisión a través de técnica wireless. Protocolo nativo:Modbus TCP o Similar.','000000000000013017','LCP',true,false,false,'AUIC05-Laboratorio de Control Automático
AURS04-Sistemas de Control Distribuido','Anual','C',false,'Anual','No incluido en instructivo',4,4,112.0,false,'UTC-779165 - IAC - INSTRUMENTO WIRELESS PARA MEDI'),
('A-002','Amperímetro análogo','Yokogawa modelo 2013 rango 2/5/10 Amperes CA, o similar','S/C PD','PAÑOL',true,true,false,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,148.22,false,'no tiene codigo o no aparece en el estandar de carrera'),
('A-003','Amperímetro tenaza','True rms 1000A, mide potencia activa, aparente, reactiva, armónicos, coseno fi, frecuencia, Hioki o similar','3463','PAÑOL',false,true,true,'DCER01-Energías Renovables y Eficiencia Energética
DCRC01-Refrigeración y Climatización
ECAI01-Automatismos e Instrumentación
ECCC01-Control y Comando Eléctrico
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
HITM01-Taller Electromecánico Integrado de Máquinas
HITS01-Taller Electromecánico Integrado de Sistemas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
MOTM01-Mantenimiento Mecánico
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II','Semestral','B',false,'Anual','Area Energía',3,6,34.14,false,null),
('A-004','Amperímetro -Voltmetro Digital o Análogo AC','Amperímetro - voltimetro AC. Calibre de 0,5-1-2,5-5 , hierro móvil o electrodinámico, clase de precisión 1,5. Posición horizontal, tensión de aislación 2000 Voltios.','000000000000003470','PAÑOL',true,true,true,'DCER01-Energías Renovables y Eficiencia Energética
DCRC01-Refrigeración y Climatización
ECAI01-Automatismos e Instrumentación
ECCC01-Control y Comando Eléctrico
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
HITM01-Taller Electromecánico Integrado de Máquinas
HITS01-Taller Electromecánico Integrado de Sistemas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
MOTM01-Mantenimiento Mecánico
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II','Anual','C',false,'Anual','No incluido en instructivo',6,3,34.7,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-005','Amperímetro -Voltmetro Digital o Análogo DC','Amperímetro - voltimetro DC. Calibre de 0,5-1-2,5-5 , hierro móvil o electrodinámico, clase de precisión 1.5 Posición horizontal, aislación','000000000000003470','PAÑOL',true,true,true,'DCER01-Energías Renovables y Eficiencia Energética
DCRC01-Refrigeración y Climatización
ECAI01-Automatismos e Instrumentación
ECCC01-Control y Comando Eléctrico
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
HITM01-Taller Electromecánico Integrado de Máquinas
HITS01-Taller Electromecánico Integrado de Sistemas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
MOTM01-Mantenimiento Mecánico
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II','Anual','C',false,'Anual','No incluido en instructivo',3,6,48.04,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-006','Analizador de calidad de energía eléctrica','Equipo analizador trifásicos de calidad eléctrica, Fluke Serie 434 o similar','000000000000003695','PAÑOL',false,true,true,'ELDP16-Sistemas de Iluminación
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas','Semestral','B',false,'Anual','Area Energía',2,1,152.27,false,null),
('A-007','Balanza','Digital granataria 600 gr. precisión 0,1 gr. Incluye salida RS232 gram.','000000000000003695','PAÑOL',false,false,true,'EEFG01-Física General','Anual','C',false,'Anual','No incluido en instructivo',3,3,15.13,false,null),
('A-008','Banco de Entrenamiento Electroneumático-PLC','Banco de entrenamiento, que incluya módulos de: PLC, alimentación, relés de accionamiento, luces piloto, botoneras. Considerar kit con: electroválvulas monoestables y biestables, cilindros de simple y doble efecto, manifold de dos, tres y cuatro vías, silenciadores, FLR, manómetro, sensores finales de carrera, cables con terminales conexión banana y tubing. Además, incluir compresor silencioso (45 dB) con accionamiento eléctrico, caudal de 50 litros/minuto y presión nominal máxima 8 bar (116 Psi).','000000000000032639','LUM',true,false,false,null,'Semestral','A',false,'Anual','Area Automatización y Robótica',1,1,451.6,false,'Banco de Entrenamiento Neumático/PLC'),
('A-009','Banco de entrenamiento Hidráulico/PLC','Módulos que comprendan set de componentes hidráulicos (cilindros, válvulas, acumulador), todo montado en bastidores, software de programación, kit de PLC. Se sugiere Payelec, FESTECH, Festo o similar. Debe incluir Capacitación de la maqueta por parte del proveedor.','000000000000032638','LUM',false,true,true,null,'Semestral','A',false,'Anual','Area Mecánica (Mecatrónica)',1,1,1163.08,false,null),
('A-010','Banco de Entrenamiento Neumático/PLC','Módulos que comprendan set de componentes neumáticos (cilindros, válvulas, acumulador), todo montado en bastidores, con mando manual y eléctrico, software de programación, kit de PLC. Se sugiere Payelec, FESTECH, Festo o similar. Debe incluir Capacitación de la maqueta por parte del proveedor.','S/C PD','LUM',true,true,true,null,'Semestral','A',false,'Anual','Area Mecánica (Mecatrónica)',1,1,305.66,false,null),
('A-011','Banco de Prueba de Control y Comando eléctrico de motores','Sistema formado por estructura de acero y perfil ranurado de aluminio con guía de deslizamiento para placas, módulos de acrílicos o similar que consideren: Variador de frecuencia, contactores electromagnéticos con bobina para 24 volts AC con contactos auxiliares ( 2 NA y 2 NC) mínimo, botoneras dobles (contactos NA y NC), relé térmico para motor de 1 HP, 3 Relé de tiempo neumáticos a la conexión, 1 Relé inteligente, luces pilotos de 24 Volts (verdes, rojas y amarillas), motor trifásico de un HP 380/ 660 volts y placa borne del motor. Juego cables con terminales. Alimentación trifásica y 24 volts alterno.','000000000000037467','TIC',true,true,true,null,'Semestral','A',false,'Anual','Area Automatización y Robótica',3,5,148.22,false,null),
('A-012','Banco de trabajo','Con tornillos mecánico DE 6 ´´.','0000000000027472','TIC',false,true,true,null,'Anual','C',false,'Anual','No incluido en instructivo',3,4,36.21,false,'Lo Facilita área mecánica'),
('A-013','Banco de trabajo de Instalaciones eléctricas','Estructuras metálica que contenga tableros de madera para la realización de las actividades de Instalaciones eléctricas.','000000000000027472','TIED',false,true,false,null,'Semestral','A',false,'Anual','No incluido en instructivo',3,6,23.71,false,null),
('A-014','Bobina','Rango de 3 a 6 Amperes y 220 V, con núcleo variable, macizo y laminado.','000000000000027472','LEE',false,true,false,'ELSD02-Instalaciones de Corrientes Débiles
ELSP12-Ensayo de Máquinas Eléctricas
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',6,9,16.46,false,null),
('A-015','Cable PC adapter USB','Estándar para serie 200 y 300 siemens; ó interfaz de comunicación de acuerdo a PLC adquirido','000000000000032938','PAÑOL',false,true,false,null,'Anual','C',false,'Anual','No incluido en instructivo',6,6,148.22,false,'no tiene codigo o no aparece en el estandar de carrera'),
('A-016','Calibrador de Corriente Monolazo','Monolazo y Multilazo 4-20mA','000000000000032938','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',true,'Anual','Area Automatización y Robótica',6,6,14.28,false,null),
('A-017','Calibrador de corriente simple','Simple y dual ( Lectura y simulacion de la variable)','000000000000032667','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',true,'Anual','Area Automatización y Robótica',6,6,31.19,false,null),
('A-018','Calibrador de Lazo','Fluke, o similar,salida 4 a 20 mA y 0-10 V, fluke modelo 750.','000000000000032667','PAÑOL',true,true,false,'AUIC05-Laboratorio de Control Automático','Semestral','B',true,'Anual','Area Automatización y Robótica',6,6,13.43,false,null),
('A-019','Calibrador de presión','Manométrica y Diferencial, con lectura de la corriente de salida.','000000000000032668','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',true,'Anual','Area Automatización y Robótica',6,6,48.57,false,null),
('A-020','Calibrador de Presión Manual','Manométrica y Diferencial, con lectura de la corriente de salida. Rango: 0 - 20 [psi].','000000000000033215','PAÑOL',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',6,6,42.64,false,'Calibrador de presion manual SIKA'),
('A-021','Calibrador de proceso','Multifunción (Fluke 725 o similar)','000000000000033215','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',1,1,127.22,false,null),
('A-022','Calibrador de temperatura','RTD, TC, rango PT-100, 1000, tipo J,K,R,S,T, otras.','000000000000032666','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',6,12,19.73,false,null),
('A-023','Cámara Termográfica','Fluke TIS75 9HZ o similar.','000000000000035677','PAÑOL',true,false,true,'EEECAI01-Automatismos e Instrumentación
HITM01-Taller Electromecánico Integrado de Máquinas
HITS01-Taller Electromecánico Integrado de Sistemas
MOTM01-Mantenimiento Mecánico','Semestral','A',true,'Anual','Area Mecánica (Mecatrónica)',1,2,192.29,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-024','Cámara Visión Artificial','Cámara con conexión USB 3.0, sensor ON Semiconductor PYTHON 1300 CMOS de 203 cuadros por segundo y resolución de 1.3 MP o similar.','S/C PD','LCP',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,33.37,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-025','Capacitancia','24uF, 500V','000000000000035590','PAÑOL',false,true,false,'ELSP18-Máquinas Eléctricas
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II','Anual','C',false,'Anual','No incluido en instructivo',6,6,2.14,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-026','Cargador Vehículo Eléctrico','Cargador Tipo Poste.
Tipo de conexión: Trifásica o monofásica
Tensión de entrada: 400 VAC o 230 VAC +/- 10%
Potencia máx. de entrada: 44 kW AC (64 A) ajustable
Potencia máx. de salida por conector: 22 kW AC (32 A) ajustable
Número de conectores: 2
Tipo de conectores: 2 x Socket Tipo 2
Modo: Modo 3 PWM control de acuerdo con ISO/IEC 61851-1
Vía de comunicación: Ethernet (4G/GPRS opcional)
Protocolo de comunicación: OCPP 1.6J
Interfaz usuario: Pantalla LCD e indicador LED RGB
Lector RFID: MIFARE Classic / NFC 13.56 MHz
Medidor: MID Clase 1 EN50470 3
Protecciones eléctricas: MCB (Curva C) y RCD Tipo A (30 mA)
Dimensiones: 290x450x1550 mm
Peso: 55 kg
Grado de protección: IP54 / IK10','S/C PD','TIED',false,true,false,'B301-Energias renovables y electromovilidad','Semestral','B',false,'Anual','No incluido en instructivo',1,1,172.0,false,null),
('A-027','Cargas trifásicas capacitivas','Consta de tres selectores de 4 posiciones con capacidades de valores : 1,5 uF 0,18Amp 0- 380 V ; 3,6 uF 0,44 Amp 0-380 V; 6,3 uF 0,76 Amp 0- 380 ; 11,7 uF 1,4 Amp 0 38 V o similares.','000000000000032680','LCEM',true,true,true,'AUIC05-Laboratorio de Control Automático
ECEE02-Electricidad y Electrónica Aplicada II
EEEA01-Electrónica Aplicada al Control
ELSD08-Instalaciones Eléctricas Inteligentes
ELSP16-Motores y Comando Eléctrico 
ELSP18-Máquinas Eléctricas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP05-Comando Eléctrico Industrial
ELSP06-Máquinas Eléctricas
ELSP14-Electricidad Aplicada II','Semestral','B',false,'Anual','Area Mecánica (Mecatrónica)',6,6,10.51,false,null),
('A-028','Cargas trifásicas inductivas','Consta de tres selectores de cuatro posiciones con inductancias de valores : 2,15 H- 220/380 Volts- 0,33/0,7 Amp; 1,77 H - 220/380 - 0,40/0,86 Amp; 1,57H - 220 Volts -0,45 Amp; 0,74 H -220V - 0,95 Amp. O similar','000000000000032681','LCEM',true,true,true,'AUIC05-Laboratorio de Control Automático
ECEE02-Electricidad y Electrónica Aplicada II
EEEA01-Electrónica Aplicada al Control
ELSD08-Instalaciones Eléctricas Inteligentes
ELSP16-Motores y Comando Eléctrico 
ELSP18-Máquinas Eléctricas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP05-Comando Eléctrico Industrial
ELSP06-Máquinas Eléctricas
ELSP14-Electricidad Aplicada II','Semestral','B',true,'Anual','Area Mecánica (Mecatrónica)',6,6,16.08,false,null),
('A-029','Cargas trifásicas resistivas','Consta de tres selectores de tres osiciones de resistencias de valores : 450 Ohm - 0,84 Amp - 0- 380 Volts ; 352 Ohm - 1,08 Amp - 0-380 V; 298 Ohm 1,32 Amp - 0- 380 V o similar.','000000000000032682','LCEM',true,true,true,'AUIC05-Laboratorio de Control Automático
ECEE02-Electricidad y Electrónica Aplicada II
EEEA01-Electrónica Aplicada al Control
ELSD08-Instalaciones Eléctricas Inteligentes
ELSP16-Motores y Comando Eléctrico 
ELSP18-Máquinas Eléctricas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP05-Comando Eléctrico Industrial
ELSP06-Máquinas Eléctricas
ELSP14-Electricidad Aplicada II','Semestral','B',true,'Anual','Area Mecánica (Mecatrónica)',6,6,19.9,false,null),
('A-030','Central de alarma','Con sensores Central de Alarma , Sensor de Movimiento,Fuente de Poder,Sensores Magneticos,Alarma Acustica','S/C PD','PAÑOL',false,true,false,'ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD02-Instalaciones de Corrientes Débiles
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes','Anual','C',false,'Anual','No incluido en instructivo',1,1,26.69,false,'Central de alarma'),
('A-031','Certificador de Redes LAN','Multilan 350 para categoría 6/Clase E, o similar','000000000000027406','PAÑOL',false,true,false,'ELSD02-Instalaciones de Corrientes Débiles
ELSD08-Instalaciones Eléctricas Inteligentes','Semestral','B',true,'Anual','Area Energía',2,1,63.02,false,null),
('A-032','Compresor de aire movil','2HP, caudal de 50 litros por minuto, depósito de 25 litros, modelo Festo, Indura o similar.','000000000000032700','LUM',false,true,true,null,'Anual','C',false,'Anual','No incluido en instructivo',1,2,63.24,false,null),
('A-033','Comprobador de instalaciones','Medidor multifunción. Está especialmente diseñado para el sector industrial y se diferencia del resto por su diseño ergonómico e interfaz de usuario muy intuitiva con un organizador de medidas y AUTO SECUENCIAS totalmente programables. Se controla con una gran pantalla táctil a color y cumple con las normas de funcionalidad (p.e. IEC/EN 61557) y otras normativas de referencia para comprobaciones (p.e. IEC/EN/HD 60364-4-41,...) aplicables a instrumentos de medición de corriente TRMS, pruebas de diferenciales y de impedancia de línea y bucle con 3 (y 4) hilos y mediciones de resistencia de tierra. Además el instrumento realiza muchas más pruebas y mediciones, como la monitorización de la tensión on-line, la comprobacion de la secuencia de las fases, la prueba de varistores, el cálculo PI/DAR, medidas de luminosidad, comprobación del tiempo de descarga, mediciones ISFL, pruebas IMD e inspecciones funcionales y visuales.','S/C PD','PAÑOL',false,true,false,'O410 - Proyecto electrico integrado 
o406 - Diseño de proyectos electricos en baja tension','Semestral','B',true,'Anual','Area Energía',1,1,60.0,false,'Comprobador de instalaciones electricicas FLUKE 1664FC Multifuncion Tester'),
('A-034','Comunicador HART','Comunicador HART portátil versión de software HART5/7, con librería DD actualizada a la fecha de compra y licencia de actualización de al menos 2 años.','000000000000032702','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',2,6,112.24,false,null),
('A-035','Conjunto celda de carga transmisor','Para la ejecución de pesaje estático y dinámico. Salida 4-20 mA., rango 50 Kg. Se sugiere Dytec.','000000000000032703','LEDM',true,false,false,null,'Semestral','B',false,'Anual','No incluido en instructivo',1,4,202.77,false,null),
('A-036','Conjunto Gripper neumático para manipulador Robótico','Conjunto que incluya: pinza paralela, ventosas, generador de vacío, racor rápido, tubing, kit adaptador, electroválvula 24 VDC, placas base, cable de conexión.','S/C PD','PAÑOL',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,36.9,false,null),
('A-037','Controlador de proceso','Controlador Universal con tarjeta de comunicación entrada y salida de 4-20 Ma Honeywell modelo UDC 2500, o similar','000000000000032707','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',4,2,25.17,false,null),
('A-038','Controlador Monolazo','I/O TC, PT100 4-20mA, 0-10Vcc, Comunicaciones BTC 7100','000000000000035679','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',false,'Anual','No incluido en instructivo',4,4,27.66,false,null),
('A-039','Controlador Universal','Entrada/salida TC, RTD,4-20 mA/digital, bus de comunicación Ethernet Industrial 4 canales.','000000000000032709','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',6,4,29.45,false,null),
('A-040','Convertidores Tension corriente','0-10v a 4-20 ma y viceversa','000000000000032711','PAÑOL',true,false,true,'AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC06-Programación Avanzada de PLC
AURS04-Sistemas de Control Distribuido
ECAI01-Automatismos e Instrumentación','Anual','C',false,'Anual','No incluido en instructivo',1,2,6.0,false,null),
('A-041','Detectores de nivel','Relé guarda nivel,tipo Dinil 03 G.E.','000000000000032726','LCP',false,true,true,null,'Anual','C',false,'Anual','No incluido en instructivo',6,3,5.8,false,null),
('A-042','Detectores de proximidad inductivos','Modelo SIEF-M12B-NS-K-L , o similar','000000000000005426','LEDM',false,true,false,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,2.14,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-043','Entrenador Analógico','Operacionales y sistemas de amplificación','000000000000032738','LEE',true,true,true,'ECAI01-Automatismos e Instrumentación
ECEE01-Electricidad y Electrónica Aplicada I
ENEA15-Electrónica de Potencia
ENED07-Electrónica Analógica y Digital
ENED08-Programación de Microcontroladores','Anual','C',false,'Anual','No incluido en instructivo',3,4,15.05,false,null),
('A-044','Entrenador de sistemas digitales','8 entradas digitales, 8 salidas digitales, 1 Fuente Dual, 2 fuentes Unicas de 5voltios, voltmetro con display,Modelo IDL -800 Digital Lab o similar','000000000000032739','LEE',true,true,true,'AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
ECEE02-Electricidad y Electrónica Aplicada II
EEEA01-Electrónica Aplicada al Control
ENED07-Electrónica Analógica y Digital
ENED08-Programación de Microcontroladores','Anual','C',false,'Anual','No incluido en instructivo',3,3,13.59,false,null),
('A-045','Entrenador Máquinas Eléctricas','Maqueta que incluya: motor generador, motor jaula de ardilla, motor universal, motor sincrono trifásico, cargas de tipo resistivas, inductivas, capacitivas. Transformador monofásico y trifásico, Electro Dinamometro, módulo de alimentación, instrumentos de medición de potencia eléctrica, celda de carga. Se sugiere Payelec o similar. Debe incluir la Capacitación de la maqueta por parte del proveedor.
Se sugiere disponer de PC.','000000000000032740','TIC',true,true,true,'AUIC05-Laboratorio de Control Automático
ECEE02-Electricidad y Electrónica Aplicada II
EEEA01-Electrónica Aplicada al Control
ELSD08-Instalaciones Eléctricas Inteligentes
ELSP16-Motores y Comando Eléctrico 
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP05-Comando Eléctrico Industrial
ELSP06-Máquinas Eléctricas
ELSP14-Electricidad Aplicada II','Semestral','A',false,'Anual','Area Automatización y Robótica',3,2,1193.32,false,null),
('A-046','Estacion de trabajo laboratorio electronico','FPGA Xilinx 7020 Programable NI Elvis III o similar','S/C PD','LPMB',false,true,false,'A403- Electrónica Programable e Instrumentación O405- Máquinas Eléctricas y Accionamientos','Anual','C',false,'Anual','No incluido en instructivo',2,3,18.18,false,null),
('A-047','Frecuencímetro','Digital, con la opción que incluya medidor de secuencias de fase.','000000000000032787','PAÑOL',true,true,true,'AUIC13-Controladores Lógicos Programables
AUIC03-Autómatas y Controladores Industriales
AUIC05-Laboratorio de Control Automático
ECAI01-Automatismos e Instrumentación
EEEA01-Electrónica Aplicada al Control
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELSP16-Motores y Comando Eléctrico
ELSP18-Máquinas Eléctricas
ENED08-Programación de Microcontroladores
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP05-Comando Eléctrico Industrial
ELSP14-Electricidad Aplicada II','Anual','C',false,'Anual','No incluido en instructivo',6,6,7.74,false,null),
('A-048','Fuente de Poder','Simple regulada, rango 0-30V DC/0-3A, modos de operación de voltaje constante o corriente constante, gran display LCD (independientes, salida protegida contra cortocircuitos para voltaje y corriente recomendada para uso en laboratorios educacionales. Fuente fija de 5 y 3.3 voltios, (estandar polarización arquitectura arm) interface de conexión USB o RS232. Software para PC. Con posibilidad de programación de voltajes y corrientes. Alimentación : 220 VAC','000000000000017572','PAÑOL',true,true,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',6,9,31.6,false,null),
('A-049','Fuente de Poder Dual','Dual regulada, rango 0-30V DC/0-3A, modos de operación de voltaje constante o corriente constante, gran display LCD (independientes, salida protegida contra cortocircuitos para voltaje y corriente recomendada para uso en laboratorios educacionales. Fuente fija de 5 voltios, interface de conexión USB o RS232. Software para PC. Modo de operación independiente,serie y paralelo. Alimentación : 220 VAC','000000000000032796','LEE',true,true,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',false,'Anual','Area Energía',12,12,31.6,false,null),
('A-050','Generador de señales','Generador de funciones con tecnología DDS (Direct digital synthesizer), salida dual estandarizada, generación de dos señales variables en amplitud frecuencia, y modulación digital y análoga. Pantalla LCD a color 480 x 320, señal de clock externa. Conexión USB y software de programación para generar señales arbitrarias. Rango de frecuencia de 10 Mhz','000000000000032802','LEE',true,true,true,'AUIC13-Controladores Lógicos Programables
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
EEEA01-Electrónica Aplicada al Control
ELSD08-Instalaciones Eléctricas Inteligentes
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ENED07-Electrónica Analógica y Digital
ENED08-Programación de Microcontroladores
ELSP04-Laboratorio de Medidas Eléctricas II','Anual','C',false,'Anual','No incluido en instructivo',3,7,16.0,false,null),
('A-051','Generador Electrico','Generador a gasolina monofásico manual de 1100 watt y 5 litros.','S/C PD','TIC',false,false,true,'AUIC05-Laboratorio de Control Automático
ECEE02-Electricidad y Electrónica Aplicada II
EEEA01-Electrónica Aplicada al Control
ELSD08-Instalaciones Eléctricas Inteligentes
ELSP16-Motores y Comando Eléctrico 
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP05-Comando Eléctrico Industrial
ELSP06-Máquinas Eléctricas
ELSP14-Electricidad Aplicada II','Semestral','B',false,'Anual','No incluido en instructivo',1,3,1193.32,false,null),
('A-052','Goníometro','Rango 360°','000000000000017674','PAÑOL',false,false,true,'MFA204 - Medición y Verificación','Anual','C',false,'Anual','No incluido en instructivo',1,4,9.48,false,null),
('A-053','Guantes de goma','Clase 2 (17KV) y Clase 1 (7,5KV)','S/C PD','PAÑOL',false,true,false,null,'Semestral','B',false,'Anual','No incluido en instructivo',2,2,5.18,false,null),
('A-054','Kit de Comunicaciones Industriales','Sin Recepción','000000000000032825',null,false,false,false,null,'Anual','B',false,'Anual','No incluido en instructivo',null,null,null,true,null),
('A-055','Horno de pozo seco','0-300 grados con toma de datos en línea.','000000000000027323','PAÑOL',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',false,'Anual','Area Automatización y Robótica',3,3,80.06,false,null),
('A-056','Impresora 3D','FDM o FFF de material libre, diámetro 1.75 mm, boquilla 0,4 mm (incluir boquillas de 0,6 mm y 1 mm), dimensión 20x20x25, incluir nivelador de cama automático. Maquina cerrada y Open software.','000000000000035399','PAÑOL',true,false,false,'EEAUIC09-Robótica Industrial Aplicada','Semestral','B',false,'Anual','Area Automatización y Robótica',2,2,136.95,false,null),
('A-057','Indicador de panel','Entrada tensión y corriente normalizada; 4 dígitos, configurable','000000000000032816','LCP',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',6,4,64.08,false,null),
('A-058','Instrumentación de control discreta','Con protocolo ASI (detectores inductivos, botoneras, balizas, barreras infrarrojas)','000000000000036854','PAÑOL',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',6,3,20.06,false,null),
('A-059','Kit Celda de combustible H2','El kit de revelador de pila de combustible presenta el principio de funcionamiento de la pila de combustible de electrolito de polímero sólido. HYDROFILL PRO es una estación de repostaje de sobremesa de “hidrógeno bajo demanda” diseñada para el rellenado fácil y automático de los cartuchos de hidruro metálico HYDROSTIK PRO. Agregue agua pura y conéctese a la red de CA, soluciones de energía solar o eólica de CC para obtener un sistema de hidrógeno renovable completamente autosuficiente. Compatible con dispositivos de energía de pila de combustible de más de 2 W y hasta 30 W, HYDROFILL PRO.','S/C PD','PAÑOL',false,true,false,'0405-Maquinas electricas y accionamientos A403-Electrónica Programable e Instrumentación','Semestral','B',false,'Anual','No incluido en instructivo',1,1,26.69,false,'Cajas bauker con electronica basica'),
('A-060','KIT comunicaciones','Switch, Router, con estándar ethernet con opción que incluya tester de redes y comunicación Profibus.','000000000000032825','PAÑOL',true,true,true,'AUIC13-Controladores Lógicos Programables
AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
AURS05-Sistemas de Comunicaciones Industriales
ECAI01-Automatismos e Instrumentación
ELSD02-Instalaciones de Corrientes Débiles
ELSD08-Instalaciones Eléctricas Inteligentes','Anual','C',false,'Anual','No incluido en instructivo',6,6,15.81,false,null),
('A-061','Kit de componentes basicos de electronica','Kit de Componentes Básicos de Electrónica para NI ELVIS o similar','S/C PD','PAÑOL',false,true,false,'0405-Maquinas electricas y accionamientos A403-Electrónica Programable e Instrumentación','Anual','C',false,'Anual','No incluido en instructivo',3,3,26.69,false,'Cajas bauker con electronica basica'),
('A-062','KIT de Laboratorio de Mallas a Tierra','Sistema que incluya: 2 x Electrodo Activo Erico V Vertical, Molde de Grafito Cadweld SSC 2G Plus, 20 x Soldadura Cadweld Plus 6 5F20, Ignitor Cadweld Plus, Molde de Grafito Cadweld GRC 161V Plus, 4 x Barra Tomatierra 5/8 x 1 .5 MTS, Masilla Sellante Selflex (1 Lb), Brusch Tool.','000000000000032830','PAÑOL',false,true,false,'ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELDP04-Sistemas de Puestas a Tierra','Semestral','B',false,'Anual','No incluido en instructivo',1,1,163.68,false,null),
('A-063','Maqueta de generación de energía electrica','Sin Recepción','SC/PD',null,false,false,false,null,'Anual','C',false,'Anual','Area Automatización y Robótica',null,null,null,true,null),
('A-064','Maqueta de automatización Industrial con tecnologia 4.0','Sin Recepción','SC/PD',null,false,false,false,null,'Anual','C',false,'Anual','Area Automatización y Robótica',null,null,null,true,null),
('A-065','Kit Fusionadora de Fibra Optica','Kit de fusionadora de fibra optica estos contienen, alicate, cortadora y fusionadora para sedes que no posean telecomunicaciones','S/C PD','PAÑOL',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,82.48,false,null),
('A-066','KIT maleta para Cableado Estructurado','Crinpeadora, Deschaquetadora,Pelacable,Ponchadora. Tester de Red Lan (Verificador de Cableado). Patch panel cat 5E .','000000000000035680','PAÑOL',false,true,false,'AURS05-Sistemas de Comunicaciones Industriales
ELSD02-Instalaciones de Corrientes Débiles','Anual','C',false,'Anual','No incluido en instructivo',2,1,15.0,false,null),
('A-067','Laboratorio de Potencia','Maqueta que, debe contar con los siguientes equipos para implementación de un laboratorio de media tensión: Transformador Trifásico, Equipo Compacto de Medida, Banco de Condensadores, Elementos para Conexionado con Cable Aislado M.T., más la estructura, montaje y capacitación de la maqueta por parte del proveedor.','000000000000032832','TIED',false,true,false,null,'Semestral','A',false,'Anual','Area Energía',1,1,356.04,false,null),
('A-068','Laboratorio TIA','Maqueta laboratorio Totally Integrated Automation, debe incluir PLC Industrial , paneles HMI, control de procesos industriales DCS, Redes de comunicación industrial, Relés Inteligente, módulos de conección profibus, Ethernet, instrumentación inteligente, conectores , cables de comunicación,panel operador, software de programación y otros. Debe incluir la Capacitación de la maqueta por parte del proveedor. Se sugiere Siemens o similar. Considerar el montaje de los elementos.','000000000000032831','LAU',true,false,false,null,'Semestral','A',false,'Anual','No incluido en instructivo',1,1,1172.79,false,null),
('A-069','Load Buster','TENSION NOMINAL 14,4/ 25 Kv tension maxima 27Kv capacidad interruptiva nominal 600A','000000000000033166','PAÑOL',false,true,false,'ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos','Anual','C',false,'Anual','No incluido en instructivo',1,1,67.35,false,null),
('A-070','Luxómetro','Luxómetro Digital 
-Mide en Lux y candelas, panel delantero se puede cambiar
-Operción sencilla con una mano
-Sensor de fotodiodo de silicio y filtro para obtener precisión y alta resolución
-Ajuste de cero
-Apagado automático para ahorrar batería','000000000000006477','PAÑOL',false,true,false,'ELDP16-Sistemas de Iluminación
ELSD08-Instalaciones Eléctricas Inteligentes','Anual','C',false,'Anual','No incluido en instructivo',1,1,6.94,false,null),
('A-071','Maniqui','Maniqui cuerpo entero para vestirlo con indumentaria de seguridad.','S/C PD','PAÑOL',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,5.0,false,null),
('A-072','Maqueta Central de alarma','Montaje que incluya: Central de Alarma , Sensor de Movimiento, Fuente de Poder, Sensores Magnéticos, Alarma Acústica.','S/C PD','PAÑOL',false,true,false,'ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD02-Instalaciones de Corrientes Débiles
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes','Anual','C',false,'Anual','No incluido en instructivo',1,1,55.85,false,'Maqueta Central de alarma'),
('A-073','Maqueta Didáctica para Control de Movimiento','Sin Recepción','000000000000032860',null,false,false,false,null,'Anual','C',false,'Anual','Area Automatización y Robótica',null,null,null,true,null),
('A-074','Maqueta compensadora de líneas de transmisión','Maqueta que permita visualizar la Compensación en Líneas de Transmisión, mediante capacitores u otros elementos compensadores, Power Line Series Compensator Festo o similar.','000000000000033366','LPMB',false,true,false,'ELDP11-Eficiencia Energética y ERNC
ELSD05-Automatización de los Sistemas Eléctricos
ELSE09-Protecciones de Sistemas Eléctricos','Anual','C',false,'Anual','No incluido en instructivo',1,1,121.3,false,null),
('A-075','Maqueta de Control Distribuido','Sistema de Control Distribuido, que incluya: hardware con entradas analógicas, digitales, protocolos de comunicación (FieldBus Foundation, ProfiBus y ModBus), software (servidor OPC, plataformas de desarrollo y plataformas de simulación) y servicio de configuración. Debe considerar la capacitación de los equipos por parte del proveedor.','000000000000032856','LCP',true,false,true,null,'Semestral','B',false,'Anual','Area Automatización y Robótica',1,1,667.02,false,null),
('A-076','Maqueta de Controladores Lógicos Programables, PLC','Maqueta que integre los siguientes componentes: 6 PLC con Entrada/salida discreta 24v/relay y análoga 4-20/0-10vcc, comunicaciones, 6 Licencias de software, 6 pantallas HMI, 6 módulos de switch compactos, 6 módulos de simulación, cables de interfaz, Módulo de extensión ethernet para PLC compacto, Modulo de extensión analógico, Cable PC adapter USB. Montado en soporte con perforaciones de E/S de acuerdo a los módulos, con bornes totalmente aislados para el conexionado, se sugiere luces pilotos y botoneras. Se sugiere Siemens , Honeywell, Scheneider o similar. Debe considerarse disponer de computadores para su conexión.','000000000000032708','LEDM',true,true,true,null,'Semestral','A',false,'Anual','Area Automatización y Robótica',6,2,293.92,false,null),
('A-077','Maqueta de Controladores Lógicos Programables, PLC con HMI','Kit de 6 Maquetas que integre los siguientes componentes: PLC con 8 o más entrada/salida discreta 24v/relay, mínimo 6 entradas analógicas 4-20 mAh/0-10vcc y mínimo 2 salidas analógicas 4-20 mAh/0-10vcc, comunicaciones ModBus y Ethernet Industrial, Licencias de software, pantalla HMI, 8 o más switch compactos para las entradas discretas (o de acuerdo al modelo del PLC), Cable adaptador PC USB y que posea conexion en ethernet, tambien que las salidas digitales sean transistorizadas y aparte de rele. Montado en soporte con perforaciones de E/S de acuerdo a los módulos, con bornes totalmente aislados para el conexionado, que incluya 8 o más luces pilotos y 8 o más botoneras con conectores (o de acuerdo al modelo del PLC).','000000000000032708','LEDM',true,false,false,null,'Semestral','A',false,'Anual','Area Automatización y Robótica',6,1,293.92,false,null),
('A-078','Maqueta de Energías Renovables','LabVolt 8010-7 o similar ( comprende 6 módulos )','000000000000032909','PATIO DIDÁCTICO ER',false,true,true,'ELSE09-Protecciones de Sistemas Eléctricos','Semestral','B',false,'Anual','No incluido en instructivo',1,1,37.57,false,null),
('A-079','Maqueta de entrenamiento de sistemas Mecanicos','Medición de velocidad y torque. Eficiencia. Ejes y soportes para rodamientos. Acoplamiento y alineamiento de ejes. Detección y corrección de la desnivelación del motor. Instalación y alineamiento de poleas. Instalación y tensado de la correa. Velocidad, torque, y relación de entre poleas. Mantenimiento de correas y poleas instalación y alineamiento de los sprockets. instalación y tensado de cadenas. Mantenimiento de cadenas y sprockets. Instalación y alineamiento de engranajes. Ajuste del backlash (juego) en engranajes. Buje partido para montaje de engranaje. Los trenes de engranajes.','S/C PD','TIC',false,false,true,null,'Semestral','A',false,'Anual','Area Mecánica (Mecatrónica)',1,1,244.53,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-080','Maqueta de protecciones de sobrecorrientes','Maqueta que consta de un Limitador de tensión , un guarda motor, un rele térmico, un disparador de emisión, un disparador por mínima tensión ,tres interruptor termomagnético curva B, C y D de 6 Amp. con señalización y un pulsador NA. Un amperimetro digital, un cronometro y un voltmetro, una bobina de sobretensión de 2500 Volts, un variac de 0-250 Volts 0 -60 Amp. Legrand o similar.','000000000000032857','LPMB',false,true,false,'ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD05-Automatización de los Sistemas Eléctricos
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores','Semestral','B',false,'Anual','No incluido en instructivo',1,1,151.14,false,null),
('A-081','Maqueta de protecciones diferenciales','Conta de 1 volmetro, 3 miliamperimetros digital , un diferencial de 2 x 16 amp y 10mA con señalizacion , 1 diferencial de 2x 25 amp 30mA con señalizacion , un diferencial de 2x25 300 mA, un selector de llave de una posición una resistencia de TP de 1 ohm, una de 40 ohm y una de 1000 ohm, resistencias de 1000 oh , 10000 ohm y una de 40000 ohm, Legrand o similar.','000000000000032858','PAÑOL',false,true,false,'ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD05-Automatización de los Sistemas Eléctricos
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores','Semestral','B',false,'Anual','No incluido en instructivo',1,1,92.7,false,null),
('A-082','Maqueta de Protecciones en MT/AT','Maqueta que permita implementar un reconectado automático el cual pueda trabajar en conjunto con las la subestación eléctrica ya existente las sedes y permita simulación de fallas eléctricas, pero mejor aun permitir a los estudiantes programar sus relés de protección.
Estos relés permitirán gestionar programación y conexionado de dispositivos básicos pero mas comunes encontrados como son relé de sobre corriente 50 (cortocircuito), 51 ( sobrecarga), 50N y 51N ( relés de falas a tierra) además protecciones de distancia que permiten indicar en que punto de la line ocurrió la falla.','S/C PD','TIED',false,true,false,'A501-Protecciones electricas avanzadas','Semestral','B',false,'Anual','Area Energía',1,1,356.0,false,null),
('A-083','Maqueta de protecciones sobre y baja frecuencia','Maqueta que simule un sistema de Protección simulaciones para Protecciones de Generadores, Legrand, Dytec, LabVolt o similar.','000000000000032907','LCEM',false,true,false,'ELSE09-Protecciones de Sistemas Eléctricos','Semestral','B',false,'Anual','Area Energía',1,1,32.51,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-084','Maqueta de Sistema de protecciones eléctricas','Maqueta que simule un sistema real de Protección, donde se visualice un sistemas eléctricos de potencia para evitar la destrucción de instalaciones o equipos, por causa de una falla. Legrand o similar.','000000000000032906','LPMB',false,true,false,'ELSE09-Protecciones de Sistemas Eléctricos','Semestral','B',false,'Anual','No incluido en instructivo',1,1,105.19,false,null),
('A-085','Maqueta de Transmisión de energía eléctrica','Maqueta para ilustrar la generación de energía eléctrica, que permita visualizar las diferentes etapas de trasmisión de la energía, Dytec, LabVolt o similar','000000000000033367','LPMB',false,true,false,'ELDP11-Eficiencia Energética y ERNC
ELSD05-Automatización de los Sistemas Eléctricos','Semestral','B',false,'Anual','No incluido en instructivo',1,1,152.5,false,null),
('A-086','Maqueta didáctica para control de velocidad','Mediante control realimentado, Control de velocidad para un
motor de corriente alterna jaula de ardilla 1/4 HP mediante convertidor de frecuencia, con mediciones eléctricas con puntos de
medición eléctrica y formas de ondas para mediciones mediante un osciloscopio. Con opción de adquirir los datos.','000000000000032860','PAÑOL',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',false,'Anual','No incluido en instructivo',1,1,35.3,false,null),
('A-087','Maqueta didáctica sistema de refrigeración y eficiencia energética','Sistema de refrigeración en funcionamiento multi compresor, Circuito de refrigeración con 3 compresores conectados en paralelo, condensador, válvula de expansión termostática e intercambiador de calor de bobina coaxial como evaporador, intercambiador de calor para el sobre enfriamiento del refrigerante, circuito de agua de glicol con bomba y tanque con calentador, regulador multi compresor para el funcionamiento en paralelo de los compresores, separación de aceite del refrigerante en el lado de suministro y retorno al lado de admisión de los compresores, ventilador en el condensador con velocidad ajustable, Software para adquisición de datos via USB bajo Windows XP o Windows Vista
Datos técnicos
3 compresores
- capacidad de refrigeracion: cada 1584W a -10 ° C / 55 ° C
- consumo de energia: cada 1156W a -10 ° C / 55 ° C
Condensador con ventilador
- capacidad: 4100W
- caudal de aire: 1250 m3 / h
Capacidad del intercambiador de calor de la bobina coaxial
- 4kW a ΔT = 9K; 0,6m3 / h mezcla de glicol-agua
Bomba de mezcla de glicol-agua
- max. Caudal: 5m3 / h
- max. Cabeza: 6m
Potencia del calentador: 3kW
Tanque
- mezcla de glicol-agua: 23L
- receptor del circuito de refrigeración: 5,8L
Rangos de medición
- temperatura: 4x 0 ... 100 ° C, 4x -100 ° C ... 100 ° C
- presion: 1x -1 ... 9bar, 1x -1 ... 24bar
- caudal: 1x 1..25L / min
- potencia del compresor: 0 ... 4995W','S/C PD','TIC',false,false,true,null,'Semestral','A',false,'Anual','No incluido en instructivo',1,1,403.59,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-088','Maqueta Instrumentos wireless','Maqueta con tecnología Wireless para la medición de presión y temperatura, que incluya: transmisor, concentrador, red inalámbrica y módulo universal ISA 100. Este debe incluir el control para asignar las llaves o canales','000000000000032820','LAU',true,false,false,null,'Semestral','A',false,'Anual','Area Automatización y Robótica',1,4,466.7,false,null),
('A-089','Maqueta Motores','El banco de pruebas de servomáquinas es un completo
sistema de verificación para el análisis de máquinas
eléctricas y accionamientos. el sistema se pueden realizar operaciones
manuales y automáticas de sincronización.
La unidad de control brinda las siguientes prestaciones:
 Operación dinámica y estática en cuatro cuadrantes
 10 modos de operación seleccionables / modelos de
máquinas de trabajo (control de pares de giro, de
velocidad de giro, masa volante, accionamiento
elevador, enrrollador / calandria, ventilador,
compresor, accionamiento de bobina, carga de
definición libre en función del tiempo, sincronización
de red manual y automática)','S/C PD','LCEM',false,true,false,'O405 - Máquinas Eléctricas y Accionamientos','Semestral','A',false,'Anual','No incluido en instructivo',1,1,250.0,false,null),
('A-090','Maqueta Portátil Planta de Procesos','Set de cuatro mini maquetas portátiles para control en una variable (nivel de estanque, temperatura, posición angular y posición lineal) con interfaz para controlador en 0-10V y 4-20 mA.','S/C PD','PAÑOL',true,false,true,null,'Semestral','B',false,'Anual','No incluido en instructivo',1,1,466.7,false,null),
('A-091','Maqueta Simulador de Fallas Motor Trifásico','Maqueta que considere motor trifásico 220/380 Volt -1 HP, que permita simular fallas eléctricas, tales como bobinas abiertas, bobinas cortocircuito, falla de aislación a masa y frenado mecánico en el eje.','S/C PD','TIC',true,false,false,null,'Semestral','B',false,'Anual','No incluido en instructivo',1,1,403.59,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-092','Medidor de Aislación Analógico','500-1000 VOLTS (M. AEMC modelo 1015 ó similar) .','000000000000032880','PAÑOL',false,true,true,'ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELSP18-Máquinas Eléctricas
HITM01-Taller Electromecánico Integrado de Máquinas
ELSP18-Máquinas Eléctricas','Semestral','B',false,'Anual','No incluido en instructivo',1,1,17.06,false,null),
('A-093','Medidor de factor de potencia','Análogo Yokogawa modelo 203902, o similar','000000000000027419','PAÑOL',true,true,false,'AUIC05-Laboratorio de Control Automático
ELDP16-Sistemas de Iluminación
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELSP16-Motores y Comando Eléctrico 
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas
ELSP14-Electricidad Aplicada II','Semestral','B',false,'Anual','No incluido en instructivo',3,3,102.49,false,null),
('A-094','Medidor de potencia','Fluke 345 o similar','000000000000027419','PAÑOL',true,true,true,'AUIC05-Laboratorio de Control Automático
ELDP16-Sistemas de Iluminación
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELSP16-Motores y Comando Eléctrico 
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas
ELSP14-Electricidad Aplicada II','Semestral','A',true,'Anual','Area Mecánica (Mecatrónica)',5,5,102.49,false,null),
('A-095','Módulo de fase','Maqueta que permita visulalizar las fases balanceada y en secuencia de sun sistema, LabVolt o similar.','000000000000032904','LCEM',false,true,false,'ELSE09-Protecciones de Sistemas Eléctricos','Semestral','B',false,'Anual','No incluido en instructivo',1,1,36.31,false,null),
('A-096','Módulo de protecciones de factor de potencia','LabVolt 3825','000000000000032882','LCEM',false,true,false,'ELSE09-Protecciones de Sistemas Eléctricos','Semestral','B',false,'Anual','No incluido en instructivo',1,1,40.03,false,null),
('A-097','Módulo de protecciones de potencia inversa','LabVolt 3824 o similar','000000000000032906','LCEM',false,true,false,'ELSE09-Protecciones de Sistemas Eléctricos','Semestral','B',false,'Anual','No incluido en instructivo',1,1,37.57,false,null),
('A-098','Módulo de protecciones sobre y baja frecuencia','LabVolt 3821 o similar','S/C PD','LCEM',false,true,false,'ELSE09-Protecciones de Sistemas Eléctricos','Semestral','B',false,'Anual','No incluido en instructivo',1,1,32.51,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-099','Módulo Energías Renovables','LabVolt 8010-7 o similar ( comprende 6 módulos )','S/C PD','LCEM',false,true,false,'ELSE09-Protecciones de Sistemas Eléctricos','Semestral','B',false,'Anual','No incluido en instructivo',1,1,37.57,false,null),
('A-100','Motor asincrónico trifásico','De jaula de ardilla con doble polaridad 380/660 Volt -de 1 a 4 HP (motor dahlander)','000000000000035866','TIC',false,true,true,null,'Semestral','B',true,'Anual','Area Mecánica (Mecatrónica)',1,1,23.41,false,null) on conflict do nothing;
insert into activos (id,nombre,especificacion,codigo_peoplesoft,lugar,carrera_ar,carrera_en,carrera_me,asignaturas,frecuencia,prioridad,calibracion,frecuencia_calib,instructivo,cantidad_estandar,cantidad_necesaria,valor_unitario_uf,sin_recepcion,observaciones) values
('A-101','Motor DC','12 V y 24V','S/C PD','PAÑOL',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',6,3,8.73,false,null),
('A-102','Motor monofásico con condensador','220 Volt-1/2 HP','000000000000018891','LCEM',true,true,false,'AUIC13-Controladores Lógicos Programables
AUIC03-Autómatas y Controladores Industriales
AUIC05-Laboratorio de Control Automático
EEEA01-Electrónica Aplicada al Control
ELSP12-Ensayo de Máquinas Eléctricas
ELSP16-Motores y Comando Eléctrico 
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ENED08-Programación de Microcontroladores
ELSP05-Comando Eléctrico Industrial
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',1,3,3.42,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-103','Motor trifásico jaula de ardilla','De 380/660 Volt - de 1 a 2 HP','000000000000006651','TIC',true,true,true,null,'Semestral','B',false,'Anual','Area Mecánica (Mecatrónica)',3,3,8.73,false,null),
('A-104','Motor trifásico rotor bobinado','De 380/660 Volt -1 HP','000000000000035685','TIC',true,true,true,null,'Semestral','B',false,'Anual','Area Mecánica (Mecatrónica)',3,3,13.33,false,null),
('A-105','Multímetro digital','Fluke 87 o similar: 1000 Volts AC/DC, 10A, AC/DC, R 50Mohms, capacitancia 9,999 microfaradio, frecuencia 200 KHz','000000000000027433','PAÑOL',true,true,true,'AUIC13-Controladores Lógicos Programables
DCER01-Energías Renovables y Eficiencia Energética
ECAI01-Automatismos e Instrumentación
ECEE01-Electricidad y Electrónica Aplicada I
ECEE02-Electricidad y Electrónica Aplicada II
EEEA01-Electrónica Aplicada al Control
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD07-Instalaciones Eléctricas
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
HITM01-Taller Electromecánico Integrado de Máquinas
MOIE01-Introducción a Electromecánica
MOME01-Máquinas Electromecánicas y Seguridad Industrial
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',6,6,13.34,false,null),
('A-106','Multímetro tenaza digital','Hioki - 3281, o similar','000000000000006664','PAÑOL',true,true,false,'AUIC13-Controladores Lógicos Programables
AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
EEEA01-Electrónica Aplicada al Control
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD07-Instalaciones Eléctricas
ELSE09-Protecciones de Sistemas Eléctricos
ELSP16-Motores y Comando Eléctrico 
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP05-Comando Eléctrico Industrial
ELSP06-Máquinas Eléctricas
ELSP13-Electricidad Aplicada I
ELSP14-Electricidad Aplicada II','Anual','C',false,'Anual','No incluido en instructivo',6,3,13.34,false,null),
('A-107','Multiplexor HART','Conexión a sistema de supervisión a través de interfaz RS-485.','000000000000035452','PAÑOL',true,false,false,'AUIC05-Laboratorio de Control Automático
AURS04-Sistemas de Control Distribuido','Anual','C',false,'Anual','No incluido en instructivo',4,4,164.5,false,null),
('A-108','Multitester Digital','Marca INSTEK, o similar, mod GDM-396, digital TRUE RMS GOOD-WILL, 4½ dígitos, 3999 cuentas, medidas de : Voltaje DC : 400mV, 4V, 40V, 400V, 1000V, o similar AC : 4V, 40V, 400V, 750V Corriente AC/DC : 400mA, 4mA, 40mA, 400mA, 4A, 10A Resistencia : 400 ohm- 40Mohm, 6 rangos, Frecuencia : 10Hz a 10MHz Capacitancia : 40nF, 400nF, 4uF, 40uF, 100uF. Temperatura : -40/C a 1000 /C Autorranging para Duty Cicle. Interfase RS-232, Incluye Software.','000000000000027433','PAÑOL',true,false,false,'AUIC13-Controladores Lógicos Programables
DCER01-Energías Renovables y Eficiencia Energética
ECAI01-Automatismos e Instrumentación
ECEE01-Electricidad y Electrónica Aplicada I
ECEE02-Electricidad y Electrónica Aplicada II
EEEA01-Electrónica Aplicada al Control
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD07-Instalaciones Eléctricas
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
HITM01-Taller Electromecánico Integrado de Máquinas
MOIE01-Introducción a Electromecánica
MOME01-Máquinas Electromecánicas y Seguridad Industrial
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',6,6,13.34,false,'Multimetro Fluke 87v'),
('A-109','Osciloscopio análogo','Osciloscopio análogo, 2 canales, entrada de sincronismo externa, trigger, single, dual externo, interno. 20 MHz. Alimentación de 220 Vac.','000000000000032928','PAÑOL',true,true,true,'AUIC13-Controladores Lógicos Programables
AUIC02-Instrumentación Industrial
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
ECEE01-Electricidad y Electrónica Aplicada I
EEEA01-Electrónica Aplicada al Control
LSD08-Instalaciones Eléctricas Inteligentes
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ENED07-Electrónica Analógica y Digital
ENED08-Programación de Microcontroladores
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP13-Electricidad Aplicada I
ELSP14-Electricidad Aplicada II','Anual','C',false,'Anual','No incluido en instructivo',9,6,13.73,false,null),
('A-110','Rack de almacenaje movil para Notebook','Sin Recepción','Codigo Nuevo',null,false,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',null,null,null,true,null),
('A-111','Osciloscopio Digital','Osciloscopio digital dual, pantalla lcd color 8 pulgadas mínimo, 70 MHz de ancho de banda, muestreo 1G/s, Memoria interna de 10 MByte , conexion USB LAN Ethernet , VGA (conexion a datashow). Portable con duración de 3 horas (Batería de litio), , capacidad extensiva de disparo por ancho de pulso y de video con selección individual de línea. Software para adquisición de datos. Alimentación:220 VAC.','000000000000027434','PAÑOL',true,true,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',6,3,23.71,false,null),
('A-112','Pack de Controladores Lógicos Programables, PLC','Entrada/salida discreta 24v/relay y análoga 4-20/0-10vcc, comunicaciones ( Siemens S7-1200, o similar), que comprende los siguientes componentes:6 PLC, 6 Licencias software, 6 pantallas, 6 módulos de switch compactos, 6 módulos de simulación, cables de interfaz.','S/C PD','LEDM',true,true,false,null,'Semestral','B',false,'Anual','No incluido en instructivo',6,2,112.09,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-113','Panel de partida y control de motores','Cesión Mecanica','S/C PD','LCEM',false,false,false,null,'Semestral','A',false,'Anual','No incluido en instructivo',1,3,3.42,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-114','Panel solar fotovoltaico','Que contenga al menos dos paneles solares 150W/12V
Se sugiere realizar una maqueta (cubierta) para el montaje de estos paneles y accesorios','000000000000033993','PATIO DIDÁCTICO ER',false,true,false,null,'Semestral','A',false,'Anual','No incluido en instructivo',7,1,112.09,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-115','Pantalla HMI','TP 177b siemens , o similar','000000000000032932','PAÑOL',true,false,false,'AUIC05-Laboratorio de Control Automático
AUIC06-Programación Avanzada de PLC
AUIC09-Robótica Industrial Aplicada
AURS04-Sistemas de Control Distribuido','Anual','C',false,'Anual','No incluido en instructivo',1,3,13.61,false,null),
('A-116','Partidor suave','Danfoss (modelo VLT® Partidor Suave MCD 100) ó similar
Nota: Debe incluir PC de ser necesario','000000000000006710','TIC',true,true,true,null,'Anual','C',false,'Anual','No incluido en instructivo',9,3,16.3,false,null),
('A-117','Pértiga 2,58','Pértiga 2,58 metros, más Guante Dieléctrico de Látex, piso dieléctrico.','000000000000018192','TIED',false,true,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,20.8,false,null),
('A-118','Pértiga 3,8','Pértiga 3,8 metros, más Guante Dieléctrico de Látex, piso dieléctrico.','000000000000018192','TIED',false,true,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,20.8,false,null),
('A-119','Planta Didáctica de Control Multivariable','Planta que mida caudal, nivel, temperatura y presión, debe considerar bancos independientes para medir: temperatura, presión, nivel y caudal, con una estación de programación y monitoreo, incluir PLC y pantalla HMI. Incluye software de programación y supervisión. Se sugiere Dytec, Festo o similar. Debe incluir la Capacitación de la maqueta por parte del proveedor.','000000000000034033','LCP',true,false,false,null,'Semestral','B',false,'Anual','No incluido en instructivo',2,1,934.99,false,null),
('A-120','Plotter','ePrinter HP Designjet 520 o similar','000000000000035381','PAÑOL',true,true,false,'AUIC03-Autómatas y Controladores Industriales
AUIC05-Laboratorio de Control Automático
ELDP05-Proyectos de Instalaciones Eléctricas II
ELDP12-Proyectos de Instalaciones Eléctricas
ELDP15-Proyectos Eléctricos Integrados
ELDP16-Sistemas de Iluminación
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes
ELSP17-Accionamiento de Motores
ELDP03-Proyectos de Instalaciones Eléctricas I','Semestral','A',false,'Anual','No incluido en instructivo',1,1,88.22,false,null),
('A-121','Probador de Pinza de Resistencia de Tierra','Protección de ingreso IP54. Que permita: pruebas bifilar, trifilar y tetrafilar, prueba técnica de varilla interconectada (ART), mediciones sin estacas, prueba variable de la frecuencia, voltaje de salida seleccionable. Que incluya certificación de calibración.','000000000000032959','PAÑOL',false,true,false,'ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELDP04-Sistemas de Puestas a Tierra','Anual','C',false,'Anual','No incluido en instructivo',1,1,31.01,false,null),
('A-122','Proyecto de investigación Estación Metereologica','Estacion de monitoreo metereologico','S/C PD','PAÑOL',false,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,31.6,false,null),
('A-123','Proyecto de investigación Impresora 3D','Impresora 3D CR10S PRO V1','S/C PD','PAÑOL',false,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,31.6,false,null),
('A-124','Puente Wheastone','Portátil (Portable Double Bridge Kelvin, modelo 2769) Yokogawa, o similar','000000000000032971','PAÑOL',false,true,true,'ECAI01-Automatismos e Instrumentación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD02-Instalaciones de Corrientes Débiles
ELSD07-Instalaciones Eléctricas
ELSE09-Protecciones de Sistemas Eléctricos
ELSP18-Máquinas Eléctricas
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',1,1,51.74,false,null),
('A-125','Puerta de comunicación protocolo ASI','Compatible con sistema Deltas, PCS7, TIA o Similar','000000000000032972','PAÑOL',true,false,false,'AURS04-Sistemas de Control Distribuido','Anual','C',false,'Anual','No incluido en instructivo',6,4,24.52,false,null),
('A-126','Rack de Almacenaje','Estructura Metalica con divisiones donde permita almacenar los tableros de madera desmontables de los bancos de trabajo de instalaciones eléctricas','S/C PD','TIED',false,true,false,'A501-Protecciones electricas avanzadas','Anual','C',false,'Anual','No incluido en instructivo',1,1,356.0,false,null),
('A-127','Rectificador','De 220 V , 5 A','000000000000032976','PAÑOL',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',6,4,null,false,null),
('A-128','Reductor mecanico con motor electrico para su funcionamiento','Reductor de velocidad: - rango de potencias: 0,04 a 70 kw - rango de relaciones de reducción: estándar i= 7 a 100 y combinados vf/vf i= 200 a 5.600. - rango de pares nominales: estándar de 9 a 4800 nm - combinados de 90 a 9.000 nm.','S/C PD','TIC',false,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',2,2,18.59,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-129','Resistencia Variable Grande','Entre 100 - 200 ohm - 2,5A','000000000000035659','LEE',false,true,true,'ECAI01-Automatismos e Instrumentación
EEEA01-Electrónica Aplicada al Control
ELSD02-Instalaciones de Corrientes Débiles
ELSE09-Protecciones de Sistemas Eléctricos
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
MOME01-Máquinas Electromecánicas y Seguridad Industrial
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',3,3,7.52,false,null),
('A-130','Resistencia Variable Mediana','Entre 50 - 100 ohm - 3,5A','000000000000033308','LEE',false,true,true,'ECAI01-Automatismos e Instrumentación
ELSD02-Instalaciones de Corrientes Débiles
ELSE09-Protecciones de Sistemas Eléctricos
ELSP12-Ensayo de Máquinas Eléctricas
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',3,6,7.52,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-131','Resistencia Variable Pequeña','Entre 0 - 50 ohm- 5A','000000000000007524','LEE',false,true,true,'ECAI01-Automatismos e Instrumentación
EEEA01-Electrónica Aplicada al Control
ELSD02-Instalaciones de Corrientes Débiles
ELSP12-Ensayo de Máquinas Eléctricas
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ELDP04-Sistemas de Puestas a Tierra
ELSP02-Laboratorio de Medidas Eléctricas I
ELSP04-Laboratorio de Medidas Eléctricas II
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',3,3,7.52,false,null),
('A-132','Resistencias de partida motor rotor bobinado','500W','000000000000032988','LCEM',false,true,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,3,null,false,null),
('A-133','Riel dinámico de 1,2 m','Riel dinámico de 1,2 m, con carros de colisión y explosión, resortes, medidor de inclinación y lanzador de carros.','S/C PD','TIED',false,false,true,'EEFG01-Física General','Anual','C',false,'Anual','No incluido en instructivo',1,3,34.4,false,null),
('A-134','Robot Industrial','Kit didáctico sistema robotizado','000000000000032827','LCP',true,false,false,null,'Semestral','B',false,'Anual','Area Automatización y Robótica',1,1,727.2,false,null),
('A-135','Sensor de temperatura','PT-100 de tres Hilos con cabezal de aluminio largo vaina de 100 mm','000000000000034039','PAÑOL',true,false,true,'AUIC03-Autómatas y Controladores Industriales
AUIC05-Laboratorio de Control Automático
AURS04-Sistemas de Control Distribuido
DCRC01-Refrigeración y Climatización
ECAI01-Automatismos e Instrumentación
ECPC01-Programación de Controladores
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',1,3,8.97,false,null),
('A-136','Servomotor','1 Hp.Unidad de control con capacidad de comunicación.','000000000000033027','PAÑOL',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',1,3,20.86,false,null),
('A-137','Set Conexión','Set de conexión R3.CP/CS para Brazo Robótico ABB','S/C PD','LCP',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,36.9,false,null),
('A-138','Set de Maquetas Didácticas de Domótica','Maqueta que incluya: Paneles de Iluminación, Difusión sonora, Control de motores, Control de temperatura, Sistemas de alarma, Sistemas inalámbricos, Sistema Web. Se sugiere BTICINO o similar. Debe incluir Capacitación de la maqueta por parte del proveedor.','000000000000033040','PAÑOL',false,true,false,'AUIC13-Controladores Lógicos Programables
ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD02-Instalaciones de Corrientes Débiles
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELDP03-Proyectos de Instalaciones Eléctricas I','Semestral','B',false,'Anual','No incluido en instructivo',1,1,861.52,false,null),
('A-139','Set de Sensores discretos','Inductivo, capacitivo, encoders incremental y absoluto, barreras infrarojas, magnéticos, boyas, nivel, proximidad, de uso industrial.','000000000000033041','PAÑOL',true,false,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',1,3,20.06,false,null),
('A-140','Set EPP','Set debe incluir: elementos definidos para la realización de trabajos con radiaciones ionizantes, candados de seguridad, caja departamental, guantes, buzo piloto, arnés de seguridad, zapatos de seguridad, antiparras, respirador dos vías, filtros para respirador, protector auditivo, casco de seguridad, barbiquejo.','S/C PD','PAÑOL',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',1,1,20.06,false,null),
('A-141','Simulador de Procesos con PLC','Sistema electroneumático que incluya: estación de almacén apilador, estación de cinta transportadora y estación manipulador. Además, incluir compresor silencioso (45 dB), PLC y software simulador de circuitos electroneumáticos e hidráulicos. Debe considerar la capacitación de la maqueta por parte del proveedor.','000000000000035457','PAÑOL',true,false,true,'AUIC01-Simulador de Procesos
AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AURS04-Sistemas de Control Distribuido
DCSE01-Sistemas Electrohidráulicos y Electroneumáticos
ECAI01-Automatismos e Instrumentación
ECPC01-Programación de Controladores
HITM01-Taller Electromecánico Integrado de Máquinas','Semestral','A',false,'Anual','Area Automatización y Robótica',2,1,223.53,false,null),
('A-142','Sistema de robot Colaborativo (COBOT)','Robot colaborativo 6 grados de libertad + gripper para pick and place. Montaje en una estación de trabajo interactuando con otros elementos como correa transportadora o unidad de mecanizado. Debe incluir software de monitoreo, configuración y programación con licencia multiusuario.','S/C PD','LCP',true,false,false,null,'Semestral','B',false,'Anual','Area Automatización y Robótica',1,1,590.41,false,null),
('A-143','Sistema de Robótica Móvil','Sistema que incluya estructura móvil, controlador, set de sensores e interfases de comunicaciones. Debe considerar la capacitación de la maqueta por parte del proveedor.','S/C PD','PAÑOL',true,false,false,null,'Semestral','B',false,'Anual','Area Automatización y Robótica',6,1,157.7,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-144','Sistema láser alineador de poleas','Sistema que incluya estructura móvil, controlador, set de sensores e interfases de comunicaciones. Debe considerar la capacitación de la maqueta por parte del proveedor.','000000000000008187','PAÑOL',false,false,true,'HITM01-Taller Electromecánico Integrado de Máquinas
MOTM01-Mantenimiento Mecánico','Semestral','A',true,'Anual','Area Mecánica (Mecatrónica)',2,1,176.41,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-145','Tacómetro mecánico y digital','Lutron DT-2236 o similar','000000000000033069','PAÑOL',true,true,true,'EEEA01-Electrónica Aplicada al Control
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD07-Instalaciones Eléctricas
ELSP16-Motores y Comando Eléctrico 
ELSP17-Accionamiento de Motores
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
HITM01-Taller Electromecánico Integrado de Máquinas
MOME01-Máquinas Electromecánicas y Seguridad Industrial
MOTM01-Mantenimiento Mecánico
ELSP06-Máquinas Eléctricas','Semestral','B',true,'Anual','Area Energía',6,4,12.62,false,null),
('A-146','Taladro Pedestal','Taladro Pedestal que incluya Broca 32 mm, Portabroca 16 mm, Volteo 500 mm, 9 pasos, Altura 1775 mm, Motor 1HP','000000000000033071','PAÑOL',false,true,true,'ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD07-Instalaciones Eléctricas
MOIE01-Introducción a Electromecánica','Anual','C',false,'Anual','No incluido en instructivo',1,1,21.16,false,null),
('A-147','Tarjeta de adquisición de datos','12 bits, 4 canales, comunicación USB. National Instrument o similar','000000000000034011','PAÑOL',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',6,3,7.0,false,null),
('A-148','Tarjeta de diagnostico','Para PC, bus PCI o similar. Conexión a redes industriales Modbus RTU, Profibus Dp y PA, Fundation Fieldbus, DNP3, Modbus Plus, otros.','000000000000033169','PAÑOL',true,false,false,'AUIC05-Laboratorio de Control Automático
AURS04-Sistemas de Control Distribuido','Anual','C',false,'Anual','No incluido en instructivo',4,2,19.22,false,null),
('A-149','Telurómetro','Instrumento Geohm, Megger _AEMC _ LEM , ó similar','000000000000033078','PAÑOL',false,true,false,'ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELDP04-Sistemas de Puestas a Tierra','Semestral','B',true,'Anual','Area Energía',3,2,40.3,false,null),
('A-150','Termocuplas','Tipo J y K','000000000000017777','PAÑOL',true,false,false,'ELDP16-Sistemas de Iluminación
ELSD01-Instalaciones Eléctricas en Baja Tensión
ELSD07-Instalaciones Eléctricas
ELSD08-Instalaciones Eléctricas Inteligentes
ELSE09-Protecciones de Sistemas Eléctricos
ELDP04-Sistemas de Puestas a Tierra','Anual','C',false,'Anual','No incluido en instructivo',6,2,40.3,false,null),
('A-151','Tesla meter','El diseño del medidor digital de mano TD8620 sigue el estándar de seguridad IEC-61010-1, y se ajusta a la regulación nacional de verificación del metro JJG242-1995.
2.TD8620 El medidor digital de mano adopta no solo el sensor Hall de alta sensibilidad y el chip de conversión A/D de alta resolución, sino también la popular tecnología informática de un solo chip y la tecnología de filtrado digital.
3. tiene las ventajas de alta sensibilidad, lectura estable, bajo consumo de energía y peso ligero.
4. El rango de medición es 0-2400 TM, y la precisión básica es ± 1%. Tiene las características de cero automático, rango de medición automática, mantenimiento de valores máximos/mínimos, etc.
5. Con ajuste de luz de fondo, pantalla de potencia y función de apagado automático.','S/C PD','PAÑOL',false,true,false,'O403- Conversion electromecanica de la energia','Anual','C',false,'Anual','No incluido en instructivo',1,1,8.0,false,'Medidor de campos electromagneticos'),
('A-152','Tester Cargador Vehiculo Electrico','Tester Cargador Vehiculo Electrico','S/C PD','PAÑOL',false,true,false,null,'Semestral','A',false,'Anual','No incluido en instructivo',1,1,31.6,false,null),
('A-153','Transciever','Cambio de medio desde cableado a fibra óptica.','000000000000033085','LCP',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',2,2,5.84,false,null),
('A-154','Transductor I/P','3-15 PSI. Presion nominal, maximo 90 PSI.','000000000000035686','LAU',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,3,10.14,false,null),
('A-155','Transformador trifásico','1KVA ; 220/380 V','000000000000008078','LCEM',false,true,false,'ELSD07-Instalaciones Eléctricas
ELSP12-Ensayo de Máquinas Eléctricas
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ELSP06-Máquinas Eléctricas','Semestral','B',false,'Anual','No incluido en instructivo',6,3,3.1,false,'codigo no aplica no se encuentra en estándar de equipamiento'),
('A-156','Transmisor','Transmisor de Velocidad con Indicación; Red Lion, Entrada : Pulso desde Sensor, Rango de frecuencia: 0.01 Hz a 34 KHz, Salida : 0 a 20 mAdc, 4 a 20 o 0 a 10 Vdc. Visor : 6 dígitos LED ROJO, Configuración: Desde Teclado Frontal, Montaje : Panel Alimentación : 85 a 250 VAC
INCLUYE: Tarjeta de Salida Análoga P/N: PAXCDL10, Sensor de Proximidad Indutivo 1 KHz P/N: PSA-7B','000000000000033096','PAÑOL',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',1,3,20.28,false,null),
('A-157','Transmisor de flujo','Transmisor de Flujo convencional
Tipo de fluido : líquidos limpios
Pantalla : LCD 8 digitos
Precisión : + 2% rango total
Caja : ABS, rotección NEMA 4x
Máx. presión trabajo : 300 PSI @ 21 ºC
Máx. tempertura trabajo : 93 ºC @ 0 PSI. 
Material de Sensor, paleta y eje : PVDF
Sellos, o ring : Viton. 
No genera caída de presión totalizador con reset el cual puede ser desactivado.
Alimentación con 4 pilas AA o adaptador 16-24 VDC, reemplazo en máximo 2 
minutos para no perder información de totalizador.
Tipo de Fluido H2O','000000000000033089','LCP',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',1,3,14.73,false,null),
('A-158','Transmisor de flujo HART','Con tecnología Hart. Rango 2-50 m³/h, 4-20 mA de salida. Conexión 1/2'''' NPT.','000000000000033089','LCP',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,14.73,false,null),
('A-159','Transmisor de nivel','Ultrasonico, presión hidrostática con linealización, Resistivo. Rango 0-3 metros. 4 to 20 mAdc, Precisión : 0.25 del rango, 1” NPT M','000000000000033091','LCP',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,31.01,false,null),
('A-160','Transmisor de nivel HART','Con tecnología hart (Capacitivo, microondas, presión hidrostática con linealización para cilindros no lineales). rango 0-3 metros. 4 to 20 mAdc, HART Protocol, Configurable desde PC, 1” NPT M','000000000000033090','LCP',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,35.53,false,null),
('A-161','Transmisor de presión','Convencional 0-10 bar con salida de 4-20 mA. conexión de 1/2 NPT','000000000000034049','LCP',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,8.93,false,null),
('A-162','Transmisor de Presión Foundation Field Bus','Transmisor de presión diferencial con comunicación Foundation Field Bus. Rango: -100 a 100 psi.','S/C PD','LCP',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,36.9,false,null),
('A-163','Transmisor de presión HART','Con tecnología Hart. Rango 0-10 BAR, 4-20 mA de salida. Conexión 1/2" NPT.','000000000000033092','LCP',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',6,3,14.63,false,null),
('A-164','Transmisor de temperatura','Convencional (RTD o TC), PT100 o Termocupla. Con comunicación profibus, 4 a 20 mAdc o 0 a 10 Vdc','000000000000033094','LAU',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',6,3,8.6,false,null),
('A-165','Transmisor de temperatura HART','Con tecnología hart (RTD o TC), PT-100 o Tercocupla. Universal, 4 to 20 mAdc, 24 Vdc Loop Powered','000000000000033095','LAU',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,21.97,false,null),
('A-166','Transmisor de Temperatura Profibus','Transmisor de temperatura con comunicación Profibus.','000000000000033094','LCP',true,false,false,'ELAR01 Electivo de Tendencias del Sector Productivo y de Servicios I HIAR02 Taller de Operación y Mantenimiento de Sistemas Automatizados DCPC05 Programación Avanzada de Controladores MOSC07 Sistemas de Control Avanzado y Distribuido','Anual','C',false,'Anual','No incluido en instructivo',1,1,36.9,false,null),
('A-167','Transmisores','RTD a corriente/tensión. 4 a 20 mAdc, 24 Vdc desde el Lazo, Con comunicación Profibus o Hart','000000000000035618','LAU',true,false,true,null,'Anual','C',false,'Anual','No incluido en instructivo',1,3,16.0,false,null),
('A-168','Unidad transmisora y controladora de Ph','Sensor de vidrio o semiconductor. Capacidad de comunicación HART o similar. Sistema operativo con algoritmos de control estándares.','000000000000033106','LCP',true,false,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','A',false,'Anual','No incluido en instructivo',1,3,65.82,false,null),
('A-169','Válvula de Control Motorizada','Motorizada, comando 4-20 mA. Cv:3, 1/2 pulgada NPT. Incluir soporte para usar sobre mesa.','000000000000033111','LAU',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,3,8.25,false,null),
('A-170','Válvula de Control Motorizada Inteligente','Considera válvula tipo Mariposa o Bola Segmentada 3”, Cuerpo en Acero Carbono WCB, Disco 316SS, Asiento en PTFE, Actuador Eléctrico Modulado, 220vac 50Hz, Comandos Locales (Elegir entre 4 a 20mA+Hart o Fieldbus Foundation o Profibus DP)','000000000000035687','LAU',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',6,3,74.72,false,null),
('A-171','Válvula de Control Neumática de Bola','Considera válvula tipo Bola Segmentada 3”, Cuerpo en Acero Carbono WCB, Disco 316SS, Asiento en PTFE, Actuador Neumático, posicionador inteligente (Elegir entre 4 a 20mA+Hart o Fieldbus Foundation o Profibus DP)','000000000000033171','LAU',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,74.72,false,null),
('A-172','Probador de conexión a tierra digital','Sin Recepción','S/C PD',null,false,false,false,null,'Anual',null,false,'Anual','No incluido en instructivo',1,null,null,true,null),
('A-173','Maqueta didáctica prototipos electrónica','Sin Recepción','S/C PD',null,false,false,false,null,'Anual',null,false,'Anual','No incluido en instructivo',1,null,null,true,null),
('A-174','Válvula de Control Neumática de Mariposa','Considera válvula tipo mariposa 3”, Cuerpo en Acero Carbono WCB, Disco 316SS, Asiento en PTFE, Actuador Neumático, posicionador inteligente (Seleccionar entre 4 a 20mA+Hart o Fieldbus Foundation o Profibus DP)','000000000000033171','LAU',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',3,3,74.7,false,null),
('A-175','Variac Monofasico','0-300 V; 5A','000000000000033112','LCEM',true,true,true,'ELSD07-Instalaciones Eléctricas
ELSP12-Ensayo de Máquinas Eléctricas
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',3,3,6.64,false,null),
('A-176','Variac trifásico','0-400 V; 5A','000000000000033113','LCEM',true,true,true,'ELSD07-Instalaciones Eléctricas
ELSP12-Ensayo de Máquinas Eléctricas
ELSP18-Máquinas Eléctricas
ENEA14-Electrónica Industrial
ENEA15-Electrónica de Potencia
ELSP06-Máquinas Eléctricas','Anual','C',false,'Anual','No incluido en instructivo',3,3,15.28,false,null),
('A-177','Variador de frecuencia','Con comunicación digital y funciones tecnológicas de control, Danffos modelo VLT VLT 5011 de 2 HP, o similar.','000000000000033114','TIC',true,true,true,null,'Anual','C',false,'Anual','No incluido en instructivo',6,6,13.2,false,null),
('A-178','Vóltmetro análogo','AC modelo 2014 - 00 Yokogawa ó similar','000000000000008179','PAÑOL',true,true,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',4,6,23.04,false,null),
('A-179','Wattmetro análogo trifásico','5/25A, 120/240V (modelo 2042 - 03) Yokogawa, o similar','000000000000008187','PAÑOL',true,true,false,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',true,'Anual','Area Energía',6,4,65.84,false,null),
('A-180','Wattmetro digital o análogo trifásico','5/25A, 120/240V (modelo 2042 - 03) Yokogawa, o similar','000000000000008187','PAÑOL',true,true,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Semestral','B',true,'Anual','Area Energía',6,3,65.84,false,null),
('A-181','Controlador Logico Programable','PLC delta dvp20sx2','S/C PD','PAÑOL',true,true,true,'AUIC02-Instrumentación Industrial
AUIC03-Autómatas y Controladores Industriales
AUIC04-Instrumentación Inteligente
AUIC05-Laboratorio de Control Automático
AUIC09-Robótica Industrial Aplicada
AURS02-Redes Industriales 
ECAI01-Automatismos e Instrumentación
HITS01-Taller Electromecánico Integrado de Sistemas','Anual','C',false,'Anual','No incluido en instructivo',0,0,null,false,null),
('A-182','Tarjeta de interconexión Profibus, Fieldbus Foundation, Hart','Tarjeta de interconexión para establecer buses de campo Profibus y Fieldbus Foundation y conversión a protocolos MODBUS/TCP y TCP-IP, Que sean multicanal, y con acoplador modbus TCP.','000000000000033111','LCP',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,100.6,false,null),
('A-183','Valvula on/off con switch posicion','Valvula neumatica de simple efecto o doble efecto con switch de posición NO','000000000000033111','LCP',true,false,false,null,'Anual','C',false,'Anual','No incluido en instructivo',1,1,38.07,false,null) on conflict do nothing;
insert into equipos (id,activo_id,marca,modelo,serie,codigo_inventario,codigo_proyecto,fecha_llegada,lugar,estado,observaciones) values
('A-001-01','A-001',null,null,null,null,null,null,'LCP','Bueno',null),
('A-001-02','A-001',null,null,null,null,null,null,'LCP','Bueno',null),
('A-001-03','A-001',null,null,null,null,null,null,'LCP','Bueno',null),
('A-001-04','A-001',null,null,null,null,null,null,'LCP','Bueno',null),
('A-002-01','A-002',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-002-02','A-002',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-002-03','A-002',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-002-04','A-002',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-002-05','A-002',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-002-06','A-002',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-003-01','A-003','HIOKI','3286-20','080202700','20-000000383298','01601CHILLA0198','2019-03-11','PAÑOL','Bueno',null),
('A-003-02','A-003',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-003-03','A-003',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-01','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-02','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-03','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-04','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-05','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-06','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-07','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-08','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-004-09','A-004',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-005-01','A-005',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-005-02','A-005',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-005-03','A-005',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-006-01','A-006',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-006-02','A-006',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-007-01','A-007',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-007-02','A-007',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-007-03','A-007',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-008-01','A-008',null,null,null,null,null,null,'LUM','Bueno',null),
('A-009-01','A-009',null,null,null,null,null,null,'LUM','Bueno',null),
('A-010-01','A-010',null,null,null,null,null,null,'LUM','Bueno',null),
('A-011-01','A-011',null,null,null,null,null,null,'TIC','Bueno',null),
('A-011-02','A-011',null,null,null,null,null,null,'TIC','Bueno',null),
('A-011-03','A-011',null,null,null,null,null,null,'TIC','Bueno',null),
('A-012-01','A-012',null,null,null,null,null,null,'TIC','Bueno',null),
('A-012-02','A-012',null,null,null,null,null,null,'TIC','Bueno',null),
('A-012-03','A-012',null,null,null,null,null,null,'TIC','Bueno',null),
('A-013-01','A-013',null,null,null,null,null,null,'TIED','Bueno',null),
('A-013-02','A-013',null,null,null,null,null,null,'TIED','Bueno',null),
('A-013-03','A-013',null,null,null,null,null,null,'TIED','Bueno',null),
('A-013-04','A-013',null,null,null,null,null,null,'TIED','Bueno',null),
('A-013-05','A-013',null,null,null,null,null,null,'TIED','Bueno',null),
('A-013-06','A-013',null,null,null,null,null,null,'TIED','Bueno',null),
('A-014-01','A-014',null,null,null,null,null,null,'LEE','Bueno',null),
('A-014-02','A-014',null,null,null,null,null,null,'LEE','Bueno',null),
('A-014-03','A-014',null,null,null,null,null,null,'LEE','Bueno',null),
('A-014-04','A-014',null,null,null,null,null,null,'LEE','Bueno',null),
('A-014-05','A-014',null,null,null,null,null,null,'LEE','Bueno',null),
('A-014-06','A-014',null,null,null,null,null,null,'LEE','Bueno',null),
('A-015-01','A-015',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-015-02','A-015',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-015-03','A-015',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-015-04','A-015',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-015-05','A-015',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-015-06','A-015',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-015-07','A-015',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-016-01','A-016',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-016-02','A-016',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-016-03','A-016',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-016-04','A-016',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-016-05','A-016',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-016-06','A-016',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-017-01','A-017',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-017-02','A-017',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-017-03','A-017',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-017-04','A-017',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-017-05','A-017',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-017-06','A-017',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-018-01','A-018',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-018-02','A-018',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-018-03','A-018',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-018-04','A-018',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-018-05','A-018',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-018-06','A-018',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-019-01','A-019',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-019-02','A-019',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-019-03','A-019',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-019-04','A-019',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-019-05','A-019',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-019-06','A-019',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-020-01','A-020',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-020-02','A-020',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-020-03','A-020',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-020-04','A-020',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-020-05','A-020',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-020-06','A-020',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-021-01','A-021',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-021-02','A-021',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-01','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-02','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-03','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-04','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-05','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-06','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-07','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-08','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-09','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-10','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null) on conflict do nothing;
insert into equipos (id,activo_id,marca,modelo,serie,codigo_inventario,codigo_proyecto,fecha_llegada,lugar,estado,observaciones) values
('A-022-11','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-022-12','A-022',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-023-01','A-023',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-023-02','A-023',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-024-01','A-024',null,null,null,null,null,null,'LCP','Bueno',null),
('A-025-01','A-025',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-025-02','A-025',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-025-03','A-025',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-025-04','A-025',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-025-05','A-025',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-025-06','A-025',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-026-01','A-026',null,null,null,null,null,null,'TIED','Bueno',null),
('A-027-01','A-027',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-027-02','A-027',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-027-03','A-027',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-027-04','A-027',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-027-05','A-027',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-027-06','A-027',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-028-01','A-028',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-028-02','A-028',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-028-03','A-028',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-028-04','A-028',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-028-05','A-028',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-028-06','A-028',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-029-01','A-029',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-029-02','A-029',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-029-03','A-029',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-029-04','A-029',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-029-05','A-029',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-029-06','A-029',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-030-01','A-030',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-030-02','A-030',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-031-01','A-031',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-031-02','A-031',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-032-01','A-032',null,null,null,null,null,null,'LUM','Bueno',null),
('A-033-01','A-033',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-034-01','A-034',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-034-02','A-034',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-034-03','A-034',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-034-04','A-034',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-034-05','A-034',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-034-06','A-034',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-035-01','A-035',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-036-01','A-036',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-036-02','A-036',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-037-01','A-037',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-037-02','A-037',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-037-03','A-037',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-037-04','A-037',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-038-01','A-038',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-038-02','A-038',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-038-03','A-038',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-038-04','A-038',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-039-01','A-039',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-039-02','A-039',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-039-03','A-039',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-039-04','A-039',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-039-05','A-039',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-039-06','A-039',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-040-01','A-040',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-041-01','A-041',null,null,null,null,null,null,'LCP','Bueno',null),
('A-041-02','A-041',null,null,null,null,null,null,'LCP','Bueno',null),
('A-041-03','A-041',null,null,null,null,null,null,'LCP','Bueno',null),
('A-041-04','A-041',null,null,null,null,null,null,'LCP','Bueno',null),
('A-041-05','A-041',null,null,null,null,null,null,'LCP','Bueno',null),
('A-041-06','A-041',null,null,null,null,null,null,'LCP','Bueno',null),
('A-042-01','A-042',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-042-02','A-042',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-042-03','A-042',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-043-01','A-043',null,null,null,null,null,null,'LEE','Bueno',null),
('A-043-02','A-043',null,null,null,null,null,null,'LEE','Bueno',null),
('A-043-03','A-043',null,null,null,null,null,null,'LEE','Bueno',null),
('A-044-01','A-044',null,null,null,null,null,null,'LEE','Bueno',null),
('A-044-02','A-044',null,null,null,null,null,null,'LEE','Bueno',null),
('A-044-03','A-044',null,null,null,null,null,null,'LEE','Bueno',null),
('A-045-01','A-045',null,null,null,null,null,null,'TIC','Bueno',null),
('A-045-02','A-045',null,null,null,null,null,null,'TIC','Bueno',null),
('A-045-03','A-045',null,null,null,null,null,null,'TIC','Bueno',null),
('A-046-01','A-046',null,null,null,null,null,null,'LPMB','Bueno',null),
('A-046-02','A-046',null,null,null,null,null,null,'LPMB','Bueno',null),
('A-047-01','A-047',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-047-02','A-047',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-047-03','A-047',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-047-04','A-047',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-047-05','A-047',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-047-06','A-047',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-048-01','A-048',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-048-02','A-048',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-048-03','A-048',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-048-04','A-048',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-048-05','A-048',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-048-06','A-048',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-049-01','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-02','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-03','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-04','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-05','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-06','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-07','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-08','A-049',null,null,null,null,null,null,'LEE','Bueno',null) on conflict do nothing;
insert into equipos (id,activo_id,marca,modelo,serie,codigo_inventario,codigo_proyecto,fecha_llegada,lugar,estado,observaciones) values
('A-049-09','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-10','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-11','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-049-12','A-049',null,null,null,null,null,null,'LEE','Bueno',null),
('A-050-01','A-050',null,null,null,null,null,null,'LEE','Bueno',null),
('A-050-02','A-050',null,null,null,null,null,null,'LEE','Bueno',null),
('A-050-03','A-050',null,null,null,null,null,null,'LEE','Bueno',null),
('A-051-01','A-051',null,null,null,null,null,null,'TIC','Bueno',null),
('A-052-01','A-052',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-052-02','A-052',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-052-03','A-052',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-052-04','A-052',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-053-01','A-053',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-053-02','A-053',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-055-01','A-055',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-055-02','A-055',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-055-03','A-055',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-056-01','A-056',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-056-02','A-056',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-057-01','A-057',null,null,null,null,null,null,'LCP','Bueno',null),
('A-057-02','A-057',null,null,null,null,null,null,'LCP','Bueno',null),
('A-057-03','A-057',null,null,null,null,null,null,'LCP','Bueno',null),
('A-057-04','A-057',null,null,null,null,null,null,'LCP','Bueno',null),
('A-057-05','A-057',null,null,null,null,null,null,'LCP','Bueno',null),
('A-057-06','A-057',null,null,null,null,null,null,'LCP','Bueno',null),
('A-058-01','A-058',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-058-02','A-058',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-058-03','A-058',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-058-04','A-058',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-058-05','A-058',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-058-06','A-058',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-059-01','A-059',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-060-01','A-060',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-060-02','A-060',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-060-03','A-060',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-060-04','A-060',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-060-05','A-060',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-060-06','A-060',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-061-01','A-061',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-061-02','A-061',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-061-03','A-061',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-062-01','A-062',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-062-02','A-062',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-065-01','A-065',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-066-01','A-066',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-066-02','A-066',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-067-01','A-067',null,null,null,null,null,null,'TIED','Bueno',null),
('A-068-01','A-068',null,null,null,null,null,null,'LAU','Bueno',null),
('A-068-02','A-068',null,null,null,null,null,null,'LAU','Bueno',null),
('A-069-01','A-069',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-070-01','A-070',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-071-01','A-071',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-072-01','A-072',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-072-02','A-072',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-074-01','A-074',null,null,null,null,null,null,'LPMB','Bueno',null),
('A-075-01','A-075',null,null,null,null,null,null,'LCP','Bueno',null),
('A-076-01','A-076',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-076-02','A-076',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-076-03','A-076',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-076-04','A-076',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-076-05','A-076',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-076-06','A-076',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-077-01','A-077',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-077-02','A-077',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-077-03','A-077',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-077-04','A-077',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-077-05','A-077',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-077-06','A-077',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-078-01','A-078',null,null,null,null,null,null,'PATIO DIDÁCTICO ER','Bueno',null),
('A-079-01','A-079',null,null,null,null,null,null,'TIC','Bueno',null),
('A-080-01','A-080',null,null,null,null,null,null,'LPMB','Bueno',null),
('A-081-01','A-081',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-082-01','A-082',null,null,null,null,null,null,'TIED','Bueno',null),
('A-083-01','A-083',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-084-01','A-084',null,null,null,null,null,null,'LPMB','Bueno',null),
('A-085-01','A-085',null,null,null,null,null,null,'LPMB','Bueno',null),
('A-086-01','A-086',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-087-01','A-087',null,null,null,null,null,null,'TIC','Bueno',null),
('A-088-01','A-088',null,null,null,null,null,null,'LAU','Bueno',null),
('A-089-01','A-089',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-090-01','A-090',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-091-01','A-091',null,null,null,null,null,null,'TIC','Bueno',null),
('A-092-01','A-092',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-093-01','A-093',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-093-02','A-093',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-093-03','A-093',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-094-01','A-094',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-094-02','A-094',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-094-03','A-094',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-094-04','A-094',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-094-05','A-094',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-095-01','A-095',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-096-01','A-096',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-097-01','A-097',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-098-01','A-098',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-099-01','A-099',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-100-01','A-100',null,null,null,null,null,null,'TIC','Bueno',null),
('A-100-02','A-100',null,null,null,null,null,null,'TIC','Bueno',null),
('A-100-03','A-100',null,null,null,null,null,null,'TIC','Bueno',null),
('A-101-01','A-101',null,null,null,null,null,null,'PAÑOL','Bueno',null) on conflict do nothing;
insert into equipos (id,activo_id,marca,modelo,serie,codigo_inventario,codigo_proyecto,fecha_llegada,lugar,estado,observaciones) values
('A-101-02','A-101',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-101-03','A-101',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-101-04','A-101',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-101-05','A-101',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-101-06','A-101',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-102-01','A-102',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-103-01','A-103',null,null,null,null,null,null,'TIC','Bueno',null),
('A-103-02','A-103',null,null,null,null,null,null,'TIC','Bueno',null),
('A-103-03','A-103',null,null,null,null,null,null,'TIC','Bueno',null),
('A-104-01','A-104',null,null,null,null,null,null,'TIC','Bueno',null),
('A-104-02','A-104',null,null,null,null,null,null,'TIC','Bueno',null),
('A-104-03','A-104',null,null,null,null,null,null,'TIC','Bueno',null),
('A-105-01','A-105',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-105-02','A-105',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-105-03','A-105',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-105-04','A-105',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-105-05','A-105',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-105-06','A-105',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-106-01','A-106',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-106-02','A-106',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-106-03','A-106',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-106-04','A-106',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-106-05','A-106',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-106-06','A-106',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-107-01','A-107',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-107-02','A-107',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-107-03','A-107',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-107-04','A-107',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-107-05','A-107',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-108-01','A-108',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-108-02','A-108',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-108-03','A-108',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-108-04','A-108',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-108-05','A-108',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-108-06','A-108',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-01','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-02','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-03','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-04','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-05','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-06','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-07','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-08','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-109-09','A-109',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-111-01','A-111',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-111-02','A-111',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-111-03','A-111',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-111-04','A-111',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-111-05','A-111',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-111-06','A-111',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-111-07','A-111',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-112-01','A-112',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-112-02','A-112',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-112-03','A-112',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-112-04','A-112',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-112-05','A-112',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-112-06','A-112',null,null,null,null,null,null,'LEDM','Bueno',null),
('A-113-01','A-113',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-114-01','A-114',null,null,null,null,null,null,'PATIO DIDÁCTICO ER','Bueno',null),
('A-114-02','A-114',null,null,null,null,null,null,'PATIO DIDÁCTICO ER','Bueno',null),
('A-114-03','A-114',null,null,null,null,null,null,'PATIO DIDÁCTICO ER','Bueno',null),
('A-114-04','A-114',null,null,null,null,null,null,'PATIO DIDÁCTICO ER','Bueno',null),
('A-114-05','A-114',null,null,null,null,null,null,'PATIO DIDÁCTICO ER','Bueno',null),
('A-114-06','A-114',null,null,null,null,null,null,'PATIO DIDÁCTICO ER','Bueno',null),
('A-114-07','A-114',null,null,null,null,null,null,'PATIO DIDÁCTICO ER','Bueno',null),
('A-115-01','A-115',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-116-01','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-116-02','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-116-03','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-116-04','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-116-05','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-116-06','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-116-07','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-116-08','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-116-09','A-116',null,null,null,null,null,null,'TIC','Bueno',null),
('A-117-01','A-117',null,null,null,null,null,null,'TIED','Bueno',null),
('A-118-01','A-118',null,null,null,null,null,null,'TIED','Bueno',null),
('A-119-01','A-119',null,null,null,null,null,null,'LCP','Bueno',null),
('A-119-02','A-119',null,null,null,null,null,null,'LCP','Bueno',null),
('A-119-03','A-119',null,null,null,null,null,null,'LCP','Bueno',null),
('A-120-01','A-120',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-121-01','A-121',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-122-01','A-122',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-123-01','A-123',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-124-01','A-124',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-125-01','A-125',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-125-02','A-125',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-125-03','A-125',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-125-04','A-125',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-125-05','A-125',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-125-06','A-125',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-126-01','A-126',null,null,null,null,null,null,'TIED','Bueno',null),
('A-127-01','A-127',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-127-02','A-127',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-127-03','A-127',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-127-04','A-127',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-127-05','A-127',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-127-06','A-127',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-128-01','A-128',null,null,null,null,null,null,'TIC','Bueno',null),
('A-128-02','A-128',null,null,null,null,null,null,'TIC','Bueno',null) on conflict do nothing;
insert into equipos (id,activo_id,marca,modelo,serie,codigo_inventario,codigo_proyecto,fecha_llegada,lugar,estado,observaciones) values
('A-129-01','A-129',null,null,null,null,null,null,'LEE','Bueno',null),
('A-129-02','A-129',null,null,null,null,null,null,'LEE','Bueno',null),
('A-129-03','A-129',null,null,null,null,null,null,'LEE','Bueno',null),
('A-130-01','A-130',null,null,null,null,null,null,'LEE','Bueno',null),
('A-130-02','A-130',null,null,null,null,null,null,'LEE','Bueno',null),
('A-130-03','A-130',null,null,null,null,null,null,'LEE','Bueno',null),
('A-130-04','A-130',null,null,null,null,null,null,'LEE','Bueno',null),
('A-130-05','A-130',null,null,null,null,null,null,'LEE','Bueno',null),
('A-130-06','A-130',null,null,null,null,null,null,'LEE','Bueno',null),
('A-131-01','A-131',null,null,null,null,null,null,'LEE','Bueno',null),
('A-131-02','A-131',null,null,null,null,null,null,'LEE','Bueno',null),
('A-131-03','A-131',null,null,null,null,null,null,'LEE','Bueno',null),
('A-131-04','A-131',null,null,null,null,null,null,'LEE','Bueno',null),
('A-131-05','A-131',null,null,null,null,null,null,'LEE','Bueno',null),
('A-131-06','A-131',null,null,null,null,null,null,'LEE','Bueno',null),
('A-132-01','A-132',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-133-01','A-133',null,null,null,null,null,null,'TIED','Bueno',null),
('A-134-01','A-134',null,null,null,null,null,null,'LCP','Bueno',null),
('A-135-01','A-135',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-136-01','A-136',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-137-01','A-137',null,null,null,null,null,null,'LCP','Bueno',null),
('A-138-01','A-138',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-139-01','A-139',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-140-01','A-140',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-141-01','A-141',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-141-02','A-141',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-142-01','A-142',null,null,null,null,null,null,'LCP','Bueno',null),
('A-143-01','A-143',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-144-01','A-144',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-144-02','A-144',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-145-01','A-145',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-145-02','A-145',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-145-03','A-145',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-145-04','A-145',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-145-05','A-145',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-145-06','A-145',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-146-01','A-146',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-147-01','A-147',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-147-02','A-147',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-147-03','A-147',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-147-04','A-147',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-147-05','A-147',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-147-06','A-147',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-147-07','A-147',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-148-01','A-148',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-148-02','A-148',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-148-03','A-148',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-148-04','A-148',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-148-05','A-148',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-148-06','A-148',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-148-07','A-148',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-149-01','A-149',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-149-02','A-149',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-149-03','A-149',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-150-01','A-150',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-150-02','A-150',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-150-03','A-150',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-150-04','A-150',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-150-05','A-150',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-150-06','A-150',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-151-01','A-151',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-152-01','A-152',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-153-01','A-153',null,null,null,null,null,null,'LCP','Bueno',null),
('A-153-02','A-153',null,null,null,null,null,null,'LCP','Bueno',null),
('A-154-01','A-154',null,null,null,null,null,null,'LAU','Bueno',null),
('A-155-01','A-155',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-155-02','A-155',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-155-03','A-155',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-155-04','A-155',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-155-05','A-155',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-155-06','A-155',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-156-01','A-156',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-157-01','A-157',null,null,null,null,null,null,'LCP','Bueno',null),
('A-158-01','A-158',null,null,null,null,null,null,'LCP','Bueno',null),
('A-158-02','A-158',null,null,null,null,null,null,'LCP','Bueno',null),
('A-158-03','A-158',null,null,null,null,null,null,'LCP','Bueno',null),
('A-159-01','A-159',null,null,null,null,null,null,'LCP','Bueno',null),
('A-159-02','A-159',null,null,null,null,null,null,'LCP','Bueno',null),
('A-159-03','A-159',null,null,null,null,null,null,'LCP','Bueno',null),
('A-160-01','A-160',null,null,null,null,null,null,'LCP','Bueno',null),
('A-160-02','A-160',null,null,null,null,null,null,'LCP','Bueno',null),
('A-160-03','A-160',null,null,null,null,null,null,'LCP','Bueno',null),
('A-161-01','A-161',null,null,null,null,null,null,'LCP','Bueno',null),
('A-161-02','A-161',null,null,null,null,null,null,'LCP','Bueno',null),
('A-161-03','A-161',null,null,null,null,null,null,'LCP','Bueno',null),
('A-162-01','A-162',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-01','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-02','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-03','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-04','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-05','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-06','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-07','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-08','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-163-09','A-163',null,null,null,null,null,null,'LCP','Bueno',null),
('A-164-01','A-164',null,null,null,null,null,null,'LAU','Bueno',null),
('A-164-02','A-164',null,null,null,null,null,null,'LAU','Bueno',null),
('A-164-03','A-164',null,null,null,null,null,null,'LAU','Bueno',null),
('A-164-04','A-164',null,null,null,null,null,null,'LAU','Bueno',null),
('A-164-05','A-164',null,null,null,null,null,null,'LAU','Bueno',null) on conflict do nothing;
insert into equipos (id,activo_id,marca,modelo,serie,codigo_inventario,codigo_proyecto,fecha_llegada,lugar,estado,observaciones) values
('A-164-06','A-164',null,null,null,null,null,null,'LAU','Bueno',null),
('A-164-07','A-164',null,null,null,null,null,null,'LAU','Bueno',null),
('A-164-08','A-164',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-01','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-02','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-03','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-04','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-05','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-06','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-07','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-08','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-165-09','A-165',null,null,null,null,null,null,'LAU','Bueno',null),
('A-166-01','A-166',null,null,null,null,null,null,'LCP','Bueno',null),
('A-166-02','A-166',null,null,null,null,null,null,'LCP','Bueno',null),
('A-167-01','A-167',null,null,null,null,null,null,'LAU','Bueno',null),
('A-168-01','A-168',null,null,null,null,null,null,'LCP','Bueno',null),
('A-169-01','A-169',null,null,null,null,null,null,'LAU','Bueno',null),
('A-170-01','A-170',null,null,null,null,null,null,'LAU','Bueno',null),
('A-170-02','A-170',null,null,null,null,null,null,'LAU','Bueno',null),
('A-170-03','A-170',null,null,null,null,null,null,'LAU','Bueno',null),
('A-170-04','A-170',null,null,null,null,null,null,'LAU','Bueno',null),
('A-170-05','A-170',null,null,null,null,null,null,'LAU','Bueno',null),
('A-170-06','A-170',null,null,null,null,null,null,'LAU','Bueno',null),
('A-171-01','A-171',null,null,null,null,null,null,'LAU','Bueno',null),
('A-171-02','A-171',null,null,null,null,null,null,'LAU','Bueno',null),
('A-171-03','A-171',null,null,null,null,null,null,'LAU','Bueno',null),
('A-174-01','A-174',null,null,null,null,null,null,'LAU','Bueno',null),
('A-174-02','A-174',null,null,null,null,null,null,'LAU','Bueno',null),
('A-174-03','A-174',null,null,null,null,null,null,'LAU','Bueno',null),
('A-175-01','A-175',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-175-02','A-175',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-175-03','A-175',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-176-01','A-176',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-176-02','A-176',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-176-03','A-176',null,null,null,null,null,null,'LCEM','Bueno',null),
('A-177-01','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-177-02','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-177-03','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-177-04','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-177-05','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-177-06','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-177-07','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-177-08','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-177-09','A-177',null,null,null,null,null,null,'TIC','Bueno',null),
('A-178-01','A-178',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-178-02','A-178',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-178-03','A-178',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-178-04','A-178',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-179-01','A-179',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-179-02','A-179',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-179-03','A-179',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-179-04','A-179',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-179-05','A-179',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-179-06','A-179',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-180-01','A-180',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-180-02','A-180',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-180-03','A-180',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-180-04','A-180',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-180-05','A-180',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-180-06','A-180',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-181-01','A-181',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-181-02','A-181',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-181-03','A-181',null,null,null,null,null,null,'PAÑOL','Bueno',null),
('A-182-01','A-182',null,null,null,null,null,null,'LCP','Bueno',null),
('A-183-01','A-183',null,null,null,null,null,null,'LCP','Bueno',null) on conflict do nothing;
insert into mantenciones (activo_id,equipo_id,fecha,tipo,descripcion,realizada_por,empresa,orden_compra,costo) values
('A-001',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-002',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-004',null,'2025-10-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-005',null,'2025-10-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-006',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-007',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-008',null,'2026-03-19','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-009',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-010',null,'2026-03-19','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-011',null,'2026-03-19','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-012',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-013',null,'2026-04-28','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-014',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-015',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-016',null,'2026-05-11','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-017',null,'2026-05-11','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-018',null,'2026-03-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-019',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-020',null,'2025-11-14','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-021',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-022',null,'2025-11-14','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-023',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-024',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-025',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-026',null,'2026-03-16','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-027',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-028',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-029',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-030',null,'2026-06-15','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-031',null,'2026-06-15','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-032',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-033',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-034',null,'2025-11-14','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-035',null,'2026-03-19','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-036',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-037',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-038',null,'2026-03-19','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-039',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-040',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-041',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-042',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-043',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-044',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-045',null,'2026-03-11','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-046',null,'2025-12-10','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-047',null,'2025-11-14','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-048',null,'2025-10-06','Correctiva','Mantención Correctiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Académico Informa a Pañol - Informe de Novedades','Jaime Jimenez','INTERNO',null,null),
('A-049',null,'2026-06-15','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-050',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-051',null,'2026-03-09','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-052',null,'2026-06-15','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-053',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-055',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-056',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-057',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-058',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-059',null,'2026-06-15','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-060',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-061',null,'2026-06-08','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-062',null,'2026-03-04','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-065',null,'2026-06-08','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-066',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-067',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-068',null,'2026-03-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-069',null,'2026-06-08','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-070',null,'2025-11-14','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-071',null,'2026-06-08','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-072',null,'2026-06-08','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-074',null,'2025-09-15','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-075',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-076',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-077',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-078',null,'2026-03-16','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-079',null,'2026-06-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-080',null,'2026-03-16','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-081',null,'2026-03-05','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-082',null,'2026-06-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-083',null,'2026-03-05','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-084',null,'2026-03-19','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-085',null,'2026-03-16','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-086',null,'2026-03-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-087',null,'2026-06-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-088',null,'2026-03-18','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-089',null,'2026-06-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-090',null,'2026-03-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-091',null,'2026-03-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-092',null,'2026-06-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-093',null,'2026-06-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-094',null,'2026-06-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-095',null,'2026-03-03','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-096',null,'2026-02-27','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-097',null,'2026-02-27','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-098',null,'2026-03-18','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-099',null,'2026-02-27','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-100',null,'2026-02-27','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-101',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-102',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-103',null,'2026-02-23','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-104',null,'2026-02-23','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-105',null,'2026-06-08','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-106',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-107',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-108',null,'2026-06-08','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-109',null,'2025-10-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-111',null,'2025-10-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-112',null,'2026-03-16','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-113',null,'2026-06-08','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-114',null,'2026-03-16','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-115',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-116',null,'2026-07-20','Correctiva','Mantención Correctiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Académico Informa a Pañol - Informe de Novedades','Jaime Jimenez','INTERNO',null,null),
('A-117',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-118',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-119',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-120',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-121',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-122',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-123',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-124',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-125',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-126',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-127',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-128',null,'2025-12-10','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-129',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-130',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-131',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-132',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-133',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-134',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-135',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-136',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-137',null,'2026-05-25','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-138',null,'2026-03-03','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-139',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-140',null,'2026-05-26','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-141',null,'2026-03-16','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-142',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-143',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-144',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-145',null,'2026-06-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-146',null,'2026-06-22','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-147',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-148',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-149',null,'2026-05-25','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-150',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-151',null,'2025-10-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-152',null,'2026-03-05','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-153',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-154',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-155',null,'2026-03-19','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-156',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-157',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-158',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-159',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-160',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-161',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-162',null,'2025-12-10','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-163',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-164',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-165',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-166',null,'2026-07-13','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-167',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-168',null,'2026-03-19','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-169',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-170',null,'2025-09-01','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-171',null,'2025-08-29','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-174',null,'2025-08-29','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-175',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-176',null,'2026-07-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-177',null,'2025-10-06','Correctiva','Mantención Correctiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Académico Informa a Pañol - Informe de Novedades','Jaime Jimenez','INTERNO',null,null),
('A-178',null,'2025-10-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-179',null,'2026-05-25','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-180',null,'2026-05-25','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-181',null,'2026-04-29','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-182',null,'2026-07-06','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-183',null,'2026-09-09','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jimenez','INTERNO',null,null),
('A-003','A-003-01','2018-02-09','Preventiva','INSPECCION VISUAL Y REVISIÓN DE ESTADO DE BATERIA.','Jaime Jiménez','INTERNO',null,null),
('A-003','A-003-01','2019-03-12','Preventiva','INSPECCION VISUAL Y REVISIÓN DE ESTADO DE BATERIA.','Jaime Jiménez','INTERNO',null,null),
('A-003','A-003-01','2020-03-12','Preventiva','INSPECCION VISUAL Y REVISIÓN DE ESTADO DE BATERIA.','Jaime Jiménez','INTERNO',null,null),
('A-003','A-003-01','2021-03-10','Preventiva','INSPECCION VISUAL Y REVISIÓN DE ESTADO DE BATERIA.','Jaime Jiménez','INTERNO',null,null),
('A-003','A-003-01','2022-03-10','Preventiva','Aplicación CHECK LIST con las actividades a evaluar REV-A, REV-B, PRFG.','Jaime Jiménez','INTERNO',null,null),
('A-003','A-003-01','2023-03-10','Preventiva','Aplicación CHECK LIST con las actividades a evaluar REV-A, REV-B, PRFG.','Jaime Jiménez','INTERNO',null,null),
('A-003','A-003-01','2024-04-30','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jiménez','INTERNO',null,null),
('A-003','A-003-01','2024-10-17','Calibración','Ajuste y calibración de equipo con entrega de certificado propio.',null,'SERMANTEK','IPN572503',235000),
('A-003','A-003-01','2025-05-20','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jiménez','INTERNO',null,null),
('A-003','A-003-01','2025-10-06','Calibración','Ajuste y calibración de equipo con entrega de certificado propio.',null,'VANTEC','IPN595815',244600),
('A-003','A-003-01','2026-05-11','Preventiva','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización','Jaime Jiménez','INTERNO',null,null);
insert into config (clave,valor) values
('responsable','Jaime Jiménez Saldaña'),
('cargo','Pañolero Área Energía y Automatización'),
('area','ELECTRICIDAD'),
('sede','INACAP Chillán'),
('checklist','Inspección realizada-Mantención Preventiva
REV-A = Revisar el estado general del equipo, instrumento, cable o insumo.
REV-B = Revisar el estado eléctrico del equipo
REV-C = Realizar inspección de la precisión de la medición de los equipos
PRFG = Probar funcionamiento general del equipo
Sugerencias del Fabricante (Garantía del Equipo) - Matriz de Priorización'),
('firma',null),
('logo',null) on conflict (clave) do nothing;
commit;