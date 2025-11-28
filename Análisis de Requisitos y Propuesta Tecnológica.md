# DOCUMENTO DE ANÁLISIS DE REQUISITOS Y PROPUESTA TECNOLÓGICA

## Sistema de Gestión Inteligente de Cultivos con IoT (SGIC-IoT)

**Proyecto:** Desarrollo de software aplicando tecnologías de la cuarta revolución industrial (4RI) para los productores agrícolas

**Cliente:** Asociación de Productores de Papa de Zipaquirá  
**Fecha:** Noviembre 2025  
**Versión:** 1.0

---

## 1. CONTEXTO Y PROBLEMÁTICA

### 1.1 Situación Actual
Los productores de papa de Zipaquirá enfrentan desafíos críticos:
- Pérdidas del 30% de la cosecha por riego ineficiente
- Uso excesivo de agua (40% más del necesario)
- Detección tardía de plagas y enfermedades
- Falta de datos históricos para toma de decisiones
- Dificultad para conectar con mercados mayoristas

### 1.2 Oportunidad
Implementar un sistema inteligente que permita monitoreo en tiempo real, optimización de recursos y conexión directa con mercados.

---

## 2. ALCANCE DEL PROYECTO

### 2.1 Objetivo General
Desarrollar una plataforma web y móvil que integre sensores IoT para el monitoreo y gestión inteligente de cultivos de papa, optimizando el uso de agua, prediciendo problemas fitosanitarios y conectando productores con compradores.

### 2.2 Objetivos Específicos
1. Implementar red de sensores IoT para monitoreo de humedad, temperatura y pH del suelo
2. Desarrollar algoritmos de IA para predicción de riego óptimo
3. Crear sistema de alertas tempranas para plagas/enfermedades
4. Construir marketplace digital agricultor-comprador
5. Generar dashboards con analítica de datos históricos

### 2.3 Límites del Proyecto

**Incluye:**
- Aplicación web responsiva
- Aplicación móvil (Android)
- API REST para integración con sensores
- Dashboard de analítica
- Módulo de marketplace
- Sistema de alertas vía SMS/Push

**No Incluye:**
- Hardware de sensores (provisto por cliente)
- Instalación física de sensores
- Capacitación presencial extendida
- Mantenimiento de hardware

---

## 3. IDENTIFICACIÓN Y PRIORIZACIÓN DE REQUISITOS

### 3.1 REQUISITOS FUNCIONALES (RF)

#### RF-01: Gestión de Usuarios [PRIORIDAD: ALTA]
- RF-01.1: Registro de productores con validación de identidad
- RF-01.2: Login seguro con autenticación de dos factores
- RF-01.3: Gestión de perfiles (productor, comprador, administrador)
- RF-01.4: Recuperación de contraseña

#### RF-02: Gestión de Fincas y Lotes [PRIORIDAD: ALTA]
- RF-02.1: Registrar múltiples fincas por productor
- RF-02.2: Crear y delimitar lotes dentro de cada finca
- RF-02.3: Asociar cultivos específicos a cada lote
- RF-02.4: Geolocalización con coordenadas GPS

#### RF-03: Integración con Sensores IoT [PRIORIDAD: CRÍTICA]
- RF-03.1: Recepción de datos en tiempo real vía MQTT
- RF-03.2: Almacenamiento de lecturas cada 15 minutos
- RF-03.3: Validación de integridad de datos
- RF-03.4: Detección de sensores offline

#### RF-04: Monitoreo en Tiempo Real [PRIORIDAD: ALTA]
- RF-04.1: Visualizar humedad del suelo por lote
- RF-04.2: Mostrar temperatura ambiente y del suelo
- RF-04.3: Indicar pH del suelo
- RF-04.4: Dashboard con estado general de la finca

#### RF-05: Sistema de Riego Inteligente [PRIORIDAD: CRÍTICA]
- RF-05.1: Calcular necesidad de riego por lote usando IA
- RF-05.2: Generar recomendaciones de horario y cantidad
- RF-05.3: Activar/desactivar riego automático (integración opcional)
- RF-05.4: Historial de riego ejecutado

#### RF-06: Predicción y Alertas [PRIORIDAD: ALTA]
- RF-06.1: Predecir riesgo de plagas basado en condiciones ambientales
- RF-06.2: Alertar sobre heladas inminentes
- RF-06.3: Notificar condiciones óptimas para fertilización
- RF-06.4: Envío de alertas vía SMS, email y push notification

#### RF-07: Analítica y Reportes [PRIORIDAD: MEDIA]
- RF-07.1: Gráficos históricos de variables ambientales
- RF-07.2: Comparativo de consumo de agua entre temporadas
- RF-07.3: Reporte de productividad por lote
- RF-07.4: Exportar datos en CSV/Excel

#### RF-08: Marketplace Digital [PRIORIDAD: MEDIA]
- RF-08.1: Publicar cosechas disponibles con precio
- RF-08.2: Búsqueda de productos por comprador
- RF-08.3: Sistema de cotizaciones
- RF-08.4: Calificaciones y reseñas

#### RF-09: Gestión de Actividades Agrícolas [PRIORIDAD: BAJA]
- RF-09.1: Registrar siembras, fertilizaciones, fumigaciones
- RF-09.2: Calendario de actividades programadas
- RF-09.3: Trazabilidad de insumos utilizados

### 3.2 REQUISITOS NO FUNCIONALES (RNF)

#### RNF-01: Rendimiento
- Tiempo de respuesta API < 500ms (percentil 95)
- Procesamiento de datos de sensores en < 5 segundos
- Soporte para 500 usuarios concurrentes

#### RNF-02: Seguridad
- Encriptación SSL/TLS para todas las comunicaciones
- Almacenamiento de contraseñas con bcrypt
- Cumplimiento con Ley de Protección de Datos (Ley 1581/2012)
- Backups diarios automatizados

#### RNF-03: Disponibilidad
- Uptime del 99% (tolerancia: 7.2 horas downtime/mes)
- Recuperación ante desastres < 4 horas

#### RNF-04: Usabilidad
- Interfaz intuitiva para usuarios con baja alfabetización digital
- Aplicación móvil funcional con conectividad intermitente
- Soporte en español con terminología agrícola local

#### RNF-05: Escalabilidad
- Arquitectura que soporte crecimiento a 5,000 sensores
- Base de datos escalable horizontalmente

#### RNF-06: Compatibilidad
- Navegadores: Chrome, Firefox, Safari (últimas 2 versiones)
- Android 8.0 o superior
- Responsive design para tablets

---

## 4. ANÁLISIS DE RIESGOS POTENCIALES

| ID | Riesgo | Probabilidad | Impacto | Mitigación |
|----|--------|--------------|---------|------------|
| R1 | Falla en conectividad rural | Alta | Alto | Modo offline con sincronización, caché local |
| R2 | Resistencia al cambio tecnológico | Media | Medio | Capacitación, UI simplificada, soporte continuo |
| R3 | Datos insuficientes para IA | Media | Alto | Dataset inicial de fuentes públicas, entrenamiento iterativo |
| R4 | Sensores incompatibles | Baja | Alto | Protocolo estándar MQTT, capa de abstracción |
| R5 | Sobrecostos en cloud | Media | Medio | Monitoreo de uso, optimización de consultas, tier gratuito |
| R6 | Violación de seguridad | Baja | Crítico | Auditorías de seguridad, penetration testing, monitoreo 24/7 |

---

## 5. CRITERIOS DE ACEPTACIÓN

### Generales:
- 100% de requisitos de prioridad CRÍTICA implementados
- 90% de requisitos de prioridad ALTA implementados
- 0 bugs críticos o de seguridad en producción
- Documentación técnica y de usuario completa

### Por Módulo:
**IoT & Monitoreo:**
- Recepción exitosa de datos de al menos 20 sensores
- Latencia promedio < 10 segundos desde sensor a dashboard

**Riego Inteligente:**
- Reducción del 25% en consumo de agua (validado en piloto)
- Precisión de recomendaciones > 80%

**Marketplace:**
- Al menos 10 transacciones exitosas en fase de pruebas
- Sistema de pagos integrado funcionando

---

## 6. PROPUESTA TECNOLÓGICA JUSTIFICADA

### 6.1 Stack Tecnológico Seleccionado

#### **FRONTEND**
**Framework:** React.js 18.x  
**Justificación:**
- Ecosistema maduro con amplia comunidad
- Componentes reutilizables (crucial para dashboard con múltiples vistas)
- Excelente rendimiento con Virtual DOM
- React Native permite reutilizar lógica para app móvil

**UI Framework:** Material-UI (MUI)
- Componentes accesibles out-of-the-box
- Responsive design nativo
- Personalizable para branding

**Gestión de Estado:** Redux Toolkit
- Manejo eficiente de estado complejo (datos de múltiples sensores)
- DevTools para debugging

#### **BACKEND**
**Framework:** Node.js + Express.js  
**Justificación:**
- JavaScript full-stack (reduce curva de aprendizaje)
- Event-driven ideal para IoT en tiempo real
- NPM con librerías para MQTT, WebSockets
- Alto rendimiento en operaciones I/O

**Alternativa considerada:** Python/Django
- Rechazado: Menor rendimiento en tiempo real, aunque mejor para IA (se usará para microservicio específico)

#### **BASE DE DATOS**
**Principal:** PostgreSQL 15  
**Justificación:**
- ACID compliance (crítico para transacciones de marketplace)
- Extensión PostGIS para datos geoespaciales (coordenadas de fincas)
- Manejo eficiente de JSON (datos de sensores)
- Open source, sin costos de licencia

**Caché:** Redis
- Datos de sensores en tiempo real
- Sesiones de usuario
- Rate limiting

**Time-Series:** InfluxDB (opcional para fase 2)
- Optimizado para series temporales de sensores

#### **INTELIGENCIA ARTIFICIAL**
**Framework:** Python + TensorFlow/Scikit-learn  
**Justificación:**
- Estándar industria para ML
- Modelos pre-entrenados disponibles
- Librerías agro-específicas (AgroML)

**Modelo IA:**
- Regresión para predicción de riego
- Random Forest para detección de plagas

#### **IoT & MENSAJERÍA**
**Broker MQTT:** Mosquitto  
**Justificación:**
- Protocolo ligero para dispositivos con batería
- Publish/Subscribe ideal para múltiples sensores
- Compatible con ESP32/Arduino (sensores comunes)

**Protocolo de Comunicación:** MQTT sobre TLS

#### **PLATAFORMA CLOUD**
**Proveedor:** AWS (Amazon Web Services)  
**Justificación:**
- Free tier generoso para fase inicial
- Servicios específicos: IoT Core, Lambda, S3
- Presencia en Latinoamérica (baja latencia)

**Servicios AWS:**
- EC2: Servidor backend
- RDS: PostgreSQL managed
- S3: Almacenamiento de imágenes
- CloudWatch: Monitoreo
- SES: Envío de emails
- SNS: Notificaciones SMS

**Alternativa considerada:** Google Cloud Platform
- Rechazado: Mayor costo para nuestro volumen

#### **APLICACIÓN MÓVIL**
**Framework:** React Native  
**Justificación:**
- Reutilización de componentes del frontend web (70% código compartido)
- Rendimiento nativo
- Soporte push notifications

**Prioridad:** Solo Android en fase 1 (98% de usuarios usan Android según estudio)

#### **CONTROL DE VERSIONES & CI/CD**
**Git:** GitHub  
**CI/CD:** GitHub Actions  
**Justificación:**
- Integración nativa
- Runners gratuitos para proyectos open source
- Fácil configuración

---

### 6.2 Arquitectura de Software: **Microservicios Ligeros**

**Justificación:**
- Escalabilidad independiente (módulo IoT puede escalar sin afectar marketplace)
- Tecnologías heterogéneas (Node.js para API, Python para IA)
- Despliegue independiente reduce riesgo

**Microservicios Propuestos:**
1. **API Gateway** (Node.js/Express)
2. **Auth Service** (Node.js)
3. **IoT Data Ingestion Service** (Node.js + MQTT)
4. **Analytics & AI Service** (Python/FastAPI)
5. **Marketplace Service** (Node.js)
6. **Notification Service** (Node.js)

**Comunicación:** REST API + WebSockets (para datos en tiempo real)

---

### 6.3 Herramientas de Desarrollo

| Categoría | Herramienta | Justificación |
|-----------|-------------|---------------|
| IDE | Visual Studio Code | Ligero, extensiones para todo el stack |
| API Testing | Postman | Facilita documentación y testing de endpoints |
| Diseño UI/UX | Figma | Colaborativo, prototipado rápido |
| Gestión Proyecto | Jira | Scrum boards, seguimiento de sprints |
| Comunicación | Slack | Integración con GitHub, notificaciones |
| Documentación | Notion | Base de conocimiento centralizada |

---

## 7. PLAN DE IMPLEMENTACIÓN (FASES)

### Fase 1: MVP (8 semanas)
- Gestión usuarios y fincas
- Integración básica sensores
- Dashboard monitoreo tiempo real
- Alertas simples

### Fase 2: IA & Optimización (6 semanas)
- Sistema de riego inteligente
- Predicción de plagas
- Analítica avanzada

### Fase 3: Marketplace (4 semanas)
- Publicación productos
- Sistema cotizaciones

### Fase 4: Mejoras (continuo)
- App iOS
- Integración pagos
- Machine Learning avanzado

---

## 8. ESTIMACIÓN DE COSTOS

### Desarrollo (6 meses):
- Equipo (4 devs): $30,000 USD
- Infraestructura cloud: $500 USD/mes
- Herramientas/Licencias: $200 USD/mes
- **Total Desarrollo:** $34,200 USD

### Operación (mensual):
- Cloud hosting: $500 USD
- Mantenimiento: $1,000 USD
- Soporte: $500 USD
- **Total Mensual:** $2,000 USD

---

## 9. CONCLUSIÓN

La propuesta tecnológica presentada ofrece una solución robusta, escalable y económicamente viable para los productores de papa de Zipaquirá. La combinación de tecnologías modernas (React, Node.js, PostgreSQL, AWS) con enfoque en IoT e IA permitirá:

- Reducir consumo de agua en 25-30%
- Incrementar productividad en 15-20%
- Reducir pérdidas por plagas en 40%
- Mejorar márgenes mediante conexión directa con mercados

El uso de tecnologías open-source y cloud computing reduce barreras de entrada y permite escalabilidad futura a otras regiones y cultivos.

---

**Elaborado por:** Equipo de Análisis y Desarollo de software - 3066478 - SENA CBA  
**Aprobado por:** Andres David Rodriguez Avila  
**Fecha:** Noviembre 28, 2025