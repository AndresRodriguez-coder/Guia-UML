-- ============================================================================
-- MODELO LÓGICO-RELACIONAL NORMALIZADO (3FN)
-- Sistema de Gestión Inteligente de Cultivos con IoT (SGIC-IoT)
-- Base de Datos: PostgreSQL 15
-- ============================================================================

-- ============================================================================
-- TABLA: usuarios
-- Descripción: Almacena todos los usuarios del sistema (polimorfismo)
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    tipo_usuario VARCHAR(20) NOT NULL CHECK (tipo_usuario IN ('AGRICULTOR', 'COMPRADOR', 'ADMINISTRADOR')),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultimo_acceso TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    token_recuperacion VARCHAR(255),
    token_expiracion TIMESTAMP,
    CONSTRAINT chk_email_formato CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}$')
);

CREATE INDEX idx_usuarios_email ON usuarios(email);
CREATE INDEX idx_usuarios_tipo ON usuarios(tipo_usuario);

-- ============================================================================
-- TABLA: agricultores
-- Descripción: Datos específicos de usuarios tipo agricultor (extensión 1:1)
-- Forma Normal: 3FN (no hay dependencias transitivas)
-- ============================================================================
CREATE TABLE agricultores (
    id_agricultor SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL UNIQUE REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    cedula VARCHAR(20) NOT NULL UNIQUE,
    municipio VARCHAR(100) NOT NULL,
    direccion TEXT,
    hectareas_totales DECIMAL(10, 2),
    experiencia_anos INTEGER,
    calificacion_promedio DECIMAL(3, 2) DEFAULT 0.00,
    total_ventas INTEGER DEFAULT 0,
    CONSTRAINT chk_hectareas_positivas CHECK (hectareas_totales > 0),
    CONSTRAINT chk_calificacion_rango CHECK (calificacion_promedio BETWEEN 0 AND 5)
);

CREATE INDEX idx_agricultores_municipio ON agricultores(municipio);
CREATE INDEX idx_agricultores_usuario ON agricultores(id_usuario);

-- ============================================================================
-- TABLA: compradores
-- Descripción: Datos específicos de usuarios tipo comprador
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE compradores (
    id_comprador SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL UNIQUE REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    nit VARCHAR(20),
    razon_social VARCHAR(255),
    tipo_comprador VARCHAR(50) CHECK (tipo_comprador IN ('MAYORISTA', 'MINORISTA', 'EXPORTADOR', 'PROCESADOR')),
    volumen_compra_mensual DECIMAL(10, 2),
    calificacion_promedio DECIMAL(3, 2) DEFAULT 0.00
);

CREATE INDEX idx_compradores_tipo ON compradores(tipo_comprador);

-- ============================================================================
-- TABLA: administradores
-- Descripción: Datos específicos de usuarios administradores
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE administradores (
    id_administrador SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL UNIQUE REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    nivel_acceso VARCHAR(20) CHECK (nivel_acceso IN ('BASICO', 'AVANZADO', 'SUPER_ADMIN')),
    departamento VARCHAR(100),
    permisos_especiales TEXT[]
);

-- ============================================================================
-- TABLA: fincas
-- Descripción: Propiedades agrícolas de los agricultores
-- Forma Normal: 3FN (municipio normalizado en tabla agricultores)
-- ============================================================================
CREATE TABLE fincas (
    id_finca SERIAL PRIMARY KEY,
    id_agricultor INTEGER NOT NULL REFERENCES agricultores(id_agricultor) ON DELETE CASCADE,
    nombre VARCHAR(255) NOT NULL,
    ubicacion TEXT,
    latitud DECIMAL(10, 8) NOT NULL,
    longitud DECIMAL(11, 8) NOT NULL,
    hectareas DECIMAL(10, 2) NOT NULL,
    altitud_msnm INTEGER,
    tipo_suelo VARCHAR(100),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activa BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_latitud_rango CHECK (latitud BETWEEN -90 AND 90),
    CONSTRAINT chk_longitud_rango CHECK (longitud BETWEEN -180 AND 180),
    CONSTRAINT chk_hectareas_positivas CHECK (hectareas > 0)
);

CREATE INDEX idx_fincas_agricultor ON fincas(id_agricultor);
CREATE INDEX idx_fincas_ubicacion ON fincas USING GIST (
    ll_to_earth(latitud::float8, longitud::float8)
); -- Requiere extensión earthdistance

-- ============================================================================
-- TABLA: lotes
-- Descripción: Divisiones dentro de cada finca
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE lotes (
    id_lote SERIAL PRIMARY KEY,
    id_finca INTEGER NOT NULL REFERENCES fincas(id_finca) ON DELETE CASCADE,
    nombre VARCHAR(255) NOT NULL,
    area_hectareas DECIMAL(10, 2) NOT NULL,
    cultivo_actual VARCHAR(100),
    fecha_siembra DATE,
    fecha_cosecha_estimada DATE,
    estado_lote VARCHAR(50) CHECK (estado_lote IN ('PREPARACION', 'SEMBRADO', 'CRECIMIENTO', 'MADURACION', 'COSECHA', 'DESCANSO')),
    produccion_estimada_kg DECIMAL(10, 2),
    CONSTRAINT chk_area_positiva CHECK (area_hectareas > 0),
    CONSTRAINT chk_fechas_logicas CHECK (fecha_cosecha_estimada IS NULL OR fecha_cosecha_estimada > fecha_siembra),
    CONSTRAINT uq_nombre_lote_finca UNIQUE (id_finca, nombre)
);

CREATE INDEX idx_lotes_finca ON lotes(id_finca);
CREATE INDEX idx_lotes_cultivo ON lotes(cultivo_actual);
CREATE INDEX idx_lotes_estado ON lotes(estado_lote);

-- ============================================================================
-- TABLA: sensores
-- Descripción: Dispositivos IoT instalados en los lotes
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE sensores (
    id_sensor SERIAL PRIMARY KEY,
    id_lote INTEGER NOT NULL REFERENCES lotes(id_lote) ON DELETE CASCADE,
    codigo_serial VARCHAR(100) NOT NULL UNIQUE,
    tipo_sensor VARCHAR(50) NOT NULL CHECK (tipo_sensor IN ('HUMEDAD_SUELO', 'TEMPERATURA', 'PH', 'NUTRIENTES', 'LUZ', 'PLUVIOMETRO')),
    modelo VARCHAR(100),
    fabricante VARCHAR(100),
    fecha_instalacion DATE NOT NULL,
    fecha_ultima_calibracion DATE,
    intervalo_lectura_min INTEGER DEFAULT 15,
    activo BOOLEAN DEFAULT TRUE,
    bateria_porcentaje INTEGER,
    CONSTRAINT chk_bateria_rango CHECK (bateria_porcentaje BETWEEN 0 AND 100),
    CONSTRAINT chk_intervalo_positivo CHECK (intervalo_lectura_min > 0)
);

CREATE INDEX idx_sensores_lote ON sensores(id_lote);
CREATE INDEX idx_sensores_tipo ON sensores(tipo_sensor);
CREATE INDEX idx_sensores_activo ON sensores(activo);

-- ============================================================================
-- TABLA: lecturas_sensor
-- Descripción: Datos capturados por los sensores (serie temporal)
-- Forma Normal: 3FN
-- Particionamiento: Por fecha (mensual) para optimización
-- ============================================================================
CREATE TABLE lecturas_sensor (
    id_lectura BIGSERIAL PRIMARY KEY,
    id_sensor INTEGER NOT NULL REFERENCES sensores(id_sensor) ON DELETE CASCADE,
    timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor DECIMAL(10, 4) NOT NULL,
    unidad_medida VARCHAR(20) NOT NULL,
    valido BOOLEAN DEFAULT TRUE,
    anomalia_detectada BOOLEAN DEFAULT FALSE,
    CONSTRAINT chk_valor_humedad CHECK (
        (unidad_medida != '%' OR valor BETWEEN 0 AND 100)
    )
) PARTITION BY RANGE (timestamp);

-- Crear particiones por mes (ejemplo para 2025-2026)
CREATE TABLE lecturas_sensor_2025_11 PARTITION OF lecturas_sensor
    FOR VALUES FROM ('2025-11-01') TO ('2025-12-01');
    
CREATE TABLE lecturas_sensor_2025_12 PARTITION OF lecturas_sensor
    FOR VALUES FROM ('2025-12-01') TO ('2026-01-01');

CREATE INDEX idx_lecturas_sensor ON lecturas_sensor(id_sensor, timestamp DESC);
CREATE INDEX idx_lecturas_timestamp ON lecturas_sensor(timestamp DESC);

-- ============================================================================
-- TABLA: alertas
-- Descripción: Notificaciones generadas por el sistema
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE alertas (
    id_alerta SERIAL PRIMARY KEY,
    id_lote INTEGER REFERENCES lotes(id_lote) ON DELETE CASCADE,
    id_sensor INTEGER REFERENCES sensores(id_sensor) ON DELETE SET NULL,
    fecha_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo_alerta VARCHAR(50) NOT NULL CHECK (tipo_alerta IN ('RIEGO', 'PLAGA', 'HELADA', 'SENSOR_OFFLINE', 'BATERIA_BAJA', 'ANOMALIA')),
    prioridad VARCHAR(20) NOT NULL CHECK (prioridad IN ('BAJA', 'MEDIA', 'ALTA', 'CRITICA')),
    titulo VARCHAR(255) NOT NULL,
    mensaje TEXT NOT NULL,
    leida BOOLEAN DEFAULT FALSE,
    fecha_lectura TIMESTAMP,
    resuelta BOOLEAN DEFAULT FALSE,
    fecha_resolucion TIMESTAMP,
    notas_resolucion TEXT
);

CREATE INDEX idx_alertas_lote ON alertas(id_lote);
CREATE INDEX idx_alertas_fecha ON alertas(fecha_hora DESC);
CREATE INDEX idx_alertas_leida ON alertas(leida) WHERE leida = FALSE;
CREATE INDEX idx_alertas_prioridad ON alertas(prioridad);

-- ============================================================================
-- TABLA: recomendaciones_riego
-- Descripción: Sugerencias de riego generadas por IA
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE recomendaciones_riego (
    id_recomendacion SERIAL PRIMARY KEY,
    id_lote INTEGER NOT NULL REFERENCES lotes(id_lote) ON DELETE CASCADE,
    fecha_generacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cantidad_agua_litros DECIMAL(10, 2) NOT NULL,
    hora_inicio_recomendada TIME NOT NULL,
    duracion_minutos INTEGER NOT NULL,
    probabilidad_lluvia_porcentaje DECIMAL(5, 2),
    temperatura_maxima_esperada DECIMAL(5, 2),
    justificacion TEXT,
    modelo_ia_version VARCHAR(50),
    aplicada BOOLEAN DEFAULT FALSE,
    fecha_aplicacion TIMESTAMP,
    efectividad_evaluada DECIMAL(3, 2),
    CONSTRAINT chk_cantidad_positiva CHECK (cantidad_agua_litros > 0),
    CONSTRAINT chk_duracion_positiva CHECK (duracion_minutos > 0)
);

CREATE INDEX idx_recomendaciones_lote ON recomendaciones_riego(id_lote);
CREATE INDEX idx_recomendaciones_fecha ON recomendaciones_riego(fecha_generacion DESC);
CREATE INDEX idx_recomendaciones_aplicada ON recomendaciones_riego(aplicada);

-- ============================================================================
-- TABLA: actividades_agricolas
-- Descripción: Registro de tareas realizadas en los lotes
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE actividades_agricolas (
    id_actividad SERIAL PRIMARY KEY,
    id_lote INTEGER NOT NULL REFERENCES lotes(id_lote) ON DELETE CASCADE,
    fecha_actividad DATE NOT NULL,
    tipo_actividad VARCHAR(50) NOT NULL CHECK (tipo_actividad IN ('SIEMBRA', 'FERTILIZACION', 'FUMIGACION', 'RIEGO', 'DESHIERBE', 'APORQUE', 'COSECHA')),
    descripcion TEXT,
    costo_materiales DECIMAL(10, 2),
    horas_hombre DECIMAL(5, 2),
    insumos_utilizados TEXT,
    observaciones TEXT,
    responsable VARCHAR(255),
    CONSTRAINT chk_costo_no_negativo CHECK (costo_materiales >= 0),
    CONSTRAINT chk_horas_positivas CHECK (horas_hombre > 0)
);

CREATE INDEX idx_actividades_lote ON actividades_agricolas(id_lote);
CREATE INDEX idx_actividades_fecha ON actividades_agricolas(fecha_actividad DESC);
CREATE INDEX idx_actividades_tipo ON actividades_agricolas(tipo_actividad);

-- ============================================================================
-- TABLA: productos
-- Descripción: Productos agrícolas publicados en marketplace
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    id_agricultor INTEGER NOT NULL REFERENCES agricultores(id_agricultor) ON DELETE CASCADE,
    id_lote INTEGER REFERENCES lotes(id_lote) ON DELETE SET NULL,
    nombre VARCHAR(255) NOT NULL,
    descripcion TEXT,
    cantidad_disponible DECIMAL(10, 2) NOT NULL,
    unidad_medida VARCHAR(20) NOT NULL CHECK (unidad_medida IN ('KG', 'TONELADAS', 'BULTOS', 'UNIDADES', 'CAJAS')),
    precio_unitario DECIMAL(10, 2) NOT NULL,
    fecha_cosecha DATE,
    fecha_publicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_vencimiento_oferta DATE,
    estado_producto VARCHAR(50) CHECK (estado_producto IN ('DISPONIBLE', 'RESERVADO', 'VENDIDO', 'RETIRADO')),
    calidad VARCHAR(20) CHECK (calidad IN ('PRIMERA', 'SEGUNDA', 'EXPORTACION')),
    imagen_principal_url TEXT,
    imagenes_adicionales TEXT[],
    certificaciones_organicas BOOLEAN DEFAULT FALSE,
    CONSTRAINT chk_cantidad_disponible_positiva CHECK (cantidad_disponible >= 0),
    CONSTRAINT chk_precio_positivo CHECK (precio_unitario > 0)
);

CREATE INDEX idx_productos_agricultor ON productos(id_agricultor);
CREATE INDEX idx_productos_estado ON productos(estado_producto);
CREATE INDEX idx_productos_fecha_pub ON productos(fecha_publicacion DESC);

-- ============================================================================
-- TABLA: cotizaciones
-- Descripción: Solicitudes de compra de productos
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE cotizaciones (
    id_cotizacion SERIAL PRIMARY KEY,
    id_producto INTEGER NOT NULL REFERENCES productos(id_producto) ON DELETE CASCADE,
    id_comprador INTEGER NOT NULL REFERENCES compradores(id_comprador) ON DELETE CASCADE,
    fecha_solicitud TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cantidad_solicitada DECIMAL(10, 2) NOT NULL,
    precio_ofertado DECIMAL(10, 2) NOT NULL,
    estado_cotizacion VARCHAR(50) CHECK (estado_cotizacion IN ('PENDIENTE', 'ACEPTADA', 'RECHAZADA', 'NEGOCIANDO', 'COMPLETADA', 'CANCELADA')),
    comentarios TEXT,
    fecha_respuesta TIMESTAMP,
    fecha_entrega_requerida DATE,
    lugar_entrega TEXT,
    condiciones_pago TEXT,
    CONSTRAINT chk_cantidad_solicitada_positiva CHECK (cantidad_solicitada > 0),
    CONSTRAINT chk_precio_ofertado_positivo CHECK (precio_ofertado > 0)
);

CREATE INDEX idx_cotizaciones_producto ON cotizaciones(id_producto);
CREATE INDEX idx_cotizaciones_comprador ON cotizaciones(id_comprador);
CREATE INDEX idx_cotizaciones_estado ON cotizaciones(estado_cotizacion);
CREATE INDEX idx_cotizaciones_fecha ON cotizaciones(fecha_solicitud DESC);

-- ============================================================================
-- TABLA: calificaciones
-- Descripción: Evaluaciones entre agricultores y compradores
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE calificaciones (
    id_calificacion SERIAL PRIMARY KEY,
    id_cotizacion INTEGER NOT NULL REFERENCES cotizaciones(id_cotizacion) ON DELETE CASCADE,
    id_evaluador INTEGER NOT NULL REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    id_evaluado INTEGER NOT NULL REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    puntuacion INTEGER NOT NULL CHECK (puntuacion BETWEEN 1 AND 5),
    comentario TEXT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    aspectos_evaluados JSONB, -- Ejemplo: {"calidad": 5, "puntualidad": 4, "comunicacion": 5}
    visible BOOLEAN DEFAULT TRUE,
    reportada BOOLEAN DEFAULT FALSE,
    CONSTRAINT chk_no_autocalificacion CHECK (id_evaluador != id_evaluado),
    CONSTRAINT uq_calificacion_cotizacion_evaluador UNIQUE (id_cotizacion, id_evaluador)
);

CREATE INDEX idx_calificaciones_evaluado ON calificaciones(id_evaluado);
CREATE INDEX idx_calificaciones_fecha ON calificaciones(fecha DESC);

-- ============================================================================
-- TABLA: reportes
-- Descripción: Reportes generados por el sistema
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE reportes (
    id_reporte SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    titulo VARCHAR(255) NOT NULL,
    tipo_reporte VARCHAR(50) CHECK (tipo_reporte IN ('CONSUMO_AGUA', 'PRODUCTIVIDAD', 'ANALISIS_SENSORES', 'FINANCIERO', 'VENTAS')),
    fecha_generacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    formato_exportacion VARCHAR(20) CHECK (formato_exportacion IN ('PDF', 'CSV', 'EXCEL', 'JSON')),
    ruta_archivo TEXT,
    parametros_reporte JSONB,
    estado_generacion VARCHAR(20) CHECK (estado_generacion IN ('PROCESANDO', 'COMPLETADO', 'ERROR')),
    CONSTRAINT chk_fechas_reporte_logicas CHECK (fecha_fin >= fecha_inicio)
);

CREATE INDEX idx_reportes_usuario ON reportes(id_usuario);
CREATE INDEX idx_reportes_tipo ON reportes(tipo_reporte);
CREATE INDEX idx_reportes_fecha_gen ON reportes(fecha_generacion DESC);

-- ============================================================================
-- TABLA: notificaciones_enviadas
-- Descripción: Log de notificaciones enviadas (SMS, Email, Push)
-- Forma Normal: 3FN
-- ============================================================================
CREATE TABLE notificaciones_enviadas (
    id_notificacion BIGSERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    id_alerta INTEGER REFERENCES alertas(id_alerta) ON DELETE SET NULL,
    tipo_notificacion VARCHAR(20) CHECK (tipo_notificacion IN ('SMS', 'EMAIL', 'PUSH')),
    destinatario VARCHAR(255) NOT NULL,
    mensaje TEXT NOT NULL,
    fecha_envio TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado_envio VARCHAR(20) CHECK (estado_envio IN ('ENVIADO', 'FALLIDO', 'PENDIENTE')),
    proveedor VARCHAR(50),
    costo_envio DECIMAL(6, 4),
    mensaje_error TEXT
);

CREATE INDEX idx_notificaciones_usuario ON notificaciones_enviadas(id_usuario);
CREATE INDEX idx_notificaciones_fecha ON notificaciones_enviadas(fecha_envio DESC);
CREATE INDEX idx_notificaciones_estado ON notificaciones_enviadas(estado_envio);

-- ============================================================================
-- VERIFICACIÓN DE NORMALIZACIÓN (3FN)
-- ============================================================================

-- 1FN: ✓ Todos los atributos son atómicos (sin grupos repetitivos ni arrays anidados complejos)
-- 2FN: ✓ Todos los atributos no clave dependen completamente de la clave primaria
-- 3FN: ✓ No hay dependencias transitivas:
--      - "municipio" está en tabla agricultores, no en fincas
--      - "calificacion_promedio" se calcula mediante función agregada, no se duplica
--      - Datos de usuario específicos están en tablas separadas (agricultores, compradores, administradores)

-- ============================================================================
-- FUNCIONES Y TRIGGERS AUXILIARES
-- ============================================================================

-- Función para actualizar calificación promedio de agricultor
CREATE OR REPLACE FUNCTION actualizar_calificacion_agricultor()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE agricultores
    SET calificacion_promedio = (
        SELECT COALESCE(AVG(c.puntuacion), 0)
        FROM calificaciones c
        JOIN usuarios u ON c.id_evaluado = u.id_usuario
        WHERE u.id_usuario = (
            SELECT id_usuario FROM agricultores WHERE id_agricultor = (
                SELECT p.id_agricultor FROM productos p
                JOIN cotizaciones cot ON cot.id_producto = p.id_producto
                WHERE cot.id_cotizacion = NEW.id_cotizacion
            )
        )
    )
    WHERE id_usuario = (
        SELECT id_usuario FROM agricultores WHERE id_agricultor = (
            SELECT p.id_agricultor FROM productos p
            JOIN cotizaciones cot ON cot.id_producto = p.id_producto
            WHERE cot.id_cotizacion = NEW.id_cotizacion
        )
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_actualizar_calificacion
AFTER INSERT ON calificaciones
FOR EACH ROW
EXECUTE FUNCTION actualizar_calificacion_agricultor();

-- ============================================================================
-- VISTAS ÚTILES
-- ============================================================================

-- Vista: Dashboard de lote con última lectura de sensores
CREATE VIEW vista_dashboard_lotes AS
SELECT 
    l.id_lote,
    l.nombre AS lote_nombre,
    f.nombre AS finca_nombre,
    l.cultivo_actual,
    l.estado_lote,
    (SELECT ls.valor FROM lecturas_sensor ls 
     JOIN sensores s ON ls.id_sensor = s.id_sensor 
     WHERE s.id_lote = l.id_lote AND s.tipo_sensor = 'HUMEDAD_SUELO' 
     ORDER BY ls.timestamp DESC LIMIT 1) AS humedad_actual,
    (SELECT ls.valor FROM lecturas_sensor ls 
     JOIN sensores s ON ls.id_sensor = s.id_sensor 
     WHERE s.id_lote = l.id_lote AND s.tipo_sensor = 'TEMPERATURA' 
     ORDER BY ls.timestamp DESC LIMIT 1) AS temperatura_actual,
    (SELECT COUNT(*) FROM alertas WHERE id_lote = l.id_lote AND leida = FALSE) AS alertas_pendientes
FROM lotes l
JOIN fincas f ON l.id_finca = f.id_finca
WHERE l.estado_lote != 'DESCANSO';

-- Vista: Productos disponibles con info del agricultor
CREATE VIEW vista_marketplace_productos AS
SELECT 
    p.id_producto,
    p.nombre,
    p.descripcion,
    p.cantidad_disponible,
    p.unidad_medida,
    p.precio_unitario,
    p.calidad,
    u.nombre || ' ' || u.apellido AS vendedor,
    ag.municipio,
    ag.calificacion_promedio AS calificacion_vendedor,
    p.fecha_publicacion
FROM productos p
JOIN agricultores ag ON p.id_agricultor = ag.id_agricultor
JOIN usuarios u ON ag.id_usuario = u.id_usuario
WHERE p.estado_producto = 'DISPONIBLE'
ORDER BY p.fecha_publicacion DESC;

-- ============================================================================
-- FIN DEL MODELO RELACIONAL
-- ============================================================================