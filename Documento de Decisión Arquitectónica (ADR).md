# DOCUMENTO DE DECISIÓN ARQUITECTÓNICA (ADR)
## Sistema de Gestión Inteligente de Cultivos con IoT

**Proyecto:** SGIC-IoT  
**Fecha:** Noviembre 28, 2025  
**Estado:** Aprobada  
**Responsable:** Carlos Mendoza - Tech Lead

---

## 1. CONTEXTO Y PROBLEMA

### 1.1 Situación
Necesitamos definir la arquitectura de software para un sistema que debe:
- Gestionar datos de múltiples sensores IoT en tiempo real
- Procesar grandes volúmenes de datos (series temporales)
- Ejecutar algoritmos de Machine Learning para predicciones
- Ofrecer una interfaz web responsiva y aplicación móvil
- Escalar horizontalmente según crecimiento de usuarios y sensores
- Garantizar alta disponibilidad (99% uptime)
- Mantener bajo acoplamiento para facilitar mantenimiento

### 1.2 Restricciones
- **Presupuesto:** Limitado, preferencia por tecnologías open-source
- **Tiempo:** MVP en 12 semanas
- **Equipo:** 7 desarrolladores con experiencia en JavaScript/Python
- **Infraestructura:** Cloud-based (AWS preferido por cliente)
- **Usuarios:** Agricultores con baja conectividad intermitente

---

## 2. ALTERNATIVAS EVALUADAS

### **ALTERNATIVA 1: Arquitectura Monolítica (3 Capas)**

**Descripción:**  
Aplicación única que contiene todos los módulos (UI, lógica de negocio, acceso a datos) desplegada como una sola unidad.

```
[Frontend (React)] <--> [Backend Monolítico (Node.js)] <--> [PostgreSQL]
```

**Ventajas:**
- ✅ Simplicidad en desarrollo inicial
- ✅ Facilidad de despliegue (un solo artefacto)
- ✅ Debugging más sencillo
- ✅ Transacciones ACID garantizadas
- ✅ Menor overhead de red

**Desventajas:**
- ❌ Escalabilidad limitada (toda la app escala junta)
- ❌ Difícil adoptar nuevas tecnologías (ej: Python para IA)
- ❌ Alto acoplamiento entre módulos
- ❌ Despliegues riesgosos (todo o nada)
- ❌ Dificulta trabajo paralelo de equipos

**Veredicto:** ❌ **RECHAZADA**  
*Razón:* No soporta adecuadamente el procesamiento en tiempo real de IoT ni la integración de componentes IA en Python.

---

### **ALTERNATIVA 2: Arquitectura de Microservicios Pura**

**Descripción:**  
Múltiples servicios independientes, cada uno con su propia base de datos, comunicándose vía APIs REST/gRPC.

```
[API Gateway] -> [Auth Service] [IoT Service] [Analytics Service] 
                 [Marketplace Service] [Notification Service]
                 [ML Service (Python)]
Cada servicio con su BD propia
```

**Ventajas:**
- ✅ Escalabilidad independiente por servicio
- ✅ Tecnologías heterogéneas (Node.js + Python)
- ✅ Despliegues independientes
- ✅ Equipos autónomos por servicio
- ✅ Resiliencia (falla de un servicio no tumba todo)

**Desventajas:**
- ❌ Complejidad operacional alta (múltiples DBs, sincronización)
- ❌ Transacciones distribuidas complejas
- ❌ Overhead de red significativo
- ❌ Requiere DevOps avanzado (Kubernetes, service mesh)
- ❌ Tiempo de desarrollo mayor
- ❌ Difícil debugging de flujos end-to-end

**Veredicto:** ❌ **RECHAZADA**  
*Razón:* Sobredimensionado para MVP, equipo no tiene experiencia en orquestación de microservicios, sobrepasa presupuesto.

---

### **ALTERNATIVA 3: Arquitectura de Microservicios Ligeros (Modular Monolith Evolutivo)**

**Descripción:**  
Monolito modular bien estructurado con servicios semi-independientes que comparten BD pero se pueden separar en futuro. Módulos específicos (IoT, IA) como servicios independientes desde el inicio.

```
[Frontend React] 
    ↓
[API Gateway (Node.js)]
    ↓
[Core Backend (Node.js)] --> [PostgreSQL + Redis]
   ├─ Auth Module
   ├─ Farm Module
   ├─ Marketplace Module
   └─ Reports Module
    
[IoT Ingestion Service (Node.js + MQTT)] --> [PostgreSQL]
[ML Service (Python/FastAPI)] --> [Model Storage]
[Notification Service (Node.js)] --> [Redis Queue]
```

**Ventajas:**
- ✅ Balance entre simplicidad y escalabilidad
- ✅ Permite servicios independientes donde es crítico (IoT, IA)
- ✅ Menor complejidad operacional que microservicios puros
- ✅ Desarrollo más rápido
- ✅ Facilita evolución hacia microservicios
- ✅ Backend principal en tecnología homogénea
- ✅ Servicios especializados en tecnología óptima

**Desventajas:**
- ⚠️ Requiere disciplina para mantener módulos desacoplados
- ⚠️ Base de datos compartida puede ser cuello de botella
- ⚠️ No es 100% resiliente (falla del core afecta varios módulos)

**Veredicto:** ✅ **SELECCIONADA**  
*Razón:* Mejor balance para nuestro contexto (MVP, equipo, presupuesto, tiempo), permite evolución futura.

---

## 3. DECISIÓN: ARQUITECTURA DE MICROSERVICIOS LIGEROS

### 3.1 Componentes Principales

#### **A. Frontend Layer**
- **Web App:** React 18 + Redux Toolkit + Material-UI
- **Mobile App:** React Native (solo Android fase 1)
- **Comunicación:** REST API + WebSockets (datos real-time)

#### **B. API Gateway**
- **Tecnología:** Node.js + Express + express-gateway
- **Responsabilidades:**
  - Routing de peticiones
  - Autenticación/Autorización (JWT)
  - Rate limiting
  - CORS handling
  - Request/Response transformation

#### **C. Core Backend (Monolito Modular)**
- **Tecnología:** Node.js + Express + TypeScript
- **Módulos Internos:**
  1. **Auth Module:** Login, registro, recuperación contraseña
  2. **Farm Module:** Gestión fincas, lotes, cultivos
  3. **Marketplace Module:** Productos, cotizaciones, calificaciones
  4. **Reports Module:** Generación reportes, exportación datos
  5. **User Module:** Perfiles, preferencias
  
- **Base de Datos:** PostgreSQL (compartida entre módulos core)
- **Caché:** Redis (sesiones, datos frecuentes)

#### **D. IoT Ingestion Service (Independiente)**
- **Tecnología:** Node.js + Mosquitto MQTT Broker
- **Responsabilidades:**
  - Recepción datos MQTT de sensores
  - Validación y sanitización de datos
  - Almacenamiento en PostgreSQL (tabla optimizada)
  - Broadcasting a subscriptores vía WebSocket
  - Detección de sensores offline

**¿Por qué independiente?**
- Escala independiente (más sensores ≠ más carga en core)
- Protocolo específico (MQTT)
- Alta frecuencia de escritura

#### **E. ML/Analytics Service (Independiente)**
- **Tecnología:** Python + FastAPI + TensorFlow/Scikit-learn
- **Responsabilidades:**
  - Entrenamiento de modelos ML
  - Predicciones de riego
  - Detección de anomalías
  - Análisis de tendencias

**¿Por qué independiente?**
- Python es estándar para ML
- Recursos computacionales intensivos (GPU opcional)
- Actualizaciones frecuentes de modelos

#### **F. Notification Service (Independiente)**
- **Tecnología:** Node.js + Bull (Redis Queue)
- **Responsabilidades:**
  - Envío de alertas (SMS, Email, Push)
  - Cola de mensajes asíncronos
  - Reintento en caso de fallo
  - Integración Twilio/SendGrid/FCM

**¿Por qué independiente?**
- Operaciones asíncronas
- No debe bloquear flujo principal
- Maneja rate limits de APIs externas

---

### 3.2 Patrones Arquitectónicos Aplicados

#### **1. Modular Monolith**
- Core backend organizado en módulos con interfaces claras
- Cada módulo tiene su propia capa de servicio, controladores y modelos
- Comunicación intra-modular vía interfaces, no acceso directo

#### **2. Database per Service (Parcial)**
- Servicios independientes (IoT, ML) tienen sus propias tablas/esquemas
- Core backend comparte BD pero con namespacing por módulo
- Permite migración futura a BDs separadas

#### **3. API Gateway Pattern**
- Punto único de entrada
- Desacopla clientes de servicios backend

#### **4. Event-Driven (Asíncrono)**
- Eventos críticos (nueva lectura sensor, alerta) publicados en Redis
- Servicios se suscriben a eventos relevantes
- Desacople temporal

#### **5. CQRS Ligero (para datos IoT)**
- Lectura de datos históricos desde réplica read-only
- Escrituras a BD principal
- Mejora rendimiento de consultas analíticas

---

### 3.3 Diagrama de Arquitectura Detallado

```
┌─────────────────────────────────────────────────────────────────┐
│                         FRONTEND LAYER                           │
│  ┌──────────────────┐              ┌──────────────────┐         │
│  │   Web App React  │              │  Mobile App RN   │         │
│  │  (Desktop/Mobile)│              │    (Android)     │         │
│  └────────┬─────────┘              └────────┬─────────┘         │
└───────────┼──────────────────────────────────┼──────────────────┘
            │ HTTPS/WSS                        │ HTTPS
            └────────────┬─────────────────────┘
                         │
            ┌────────────▼─────────────┐
            │     LOAD BALANCER        │  (AWS ELB)
            │      (SSL Termination)    │
            └────────────┬─────────────┘
                         │
          ┌──────────────▼────────────────┐
          │       API GATEWAY             │
          │    (Node.js + Express)        │
          │   - Auth (JWT Validation)     │
          │   - Rate Limiting             │
          │   - Request Routing           │
          └──┬────────┬────────┬──────────┘
             │        │        │
    ┌────────▼─┐  ┌──▼─────┐  │
    │  REDIS   │  │ WebSkt │  │
    │  (Cache  │  │ Server │  │
    │ Sessions)│  └────────┘  │
    └──────────┘               │
                               │
        ┌──────────────────────┼──────────────────────┐
        │                      │                      │
┌───────▼─────────┐  ┌────────▼────────┐  ┌─────────▼────────┐
│  CORE BACKEND   │  │  IoT INGESTION  │  │   ML SERVICE     │
│   (Node.js)     │  │    SERVICE      │  │  (Python/FastAPI)│
│                 │  │  (Node.js+MQTT) │  │                  │
│ ┌─────────────┐ │  │                 │  │ ┌──────────────┐ │
│ │Auth Module  │ │  │  Mosquitto      │  │ │TensorFlow    │ │
│ │Farm Module  │ │  │  MQTT Broker    │  │ │Models        │ │
│ │Marketplace  │ │  │                 │  │ │Predictions   │ │
│ │Reports      │ │  │  Data           │  │ └──────────────┘ │
│ │User Module  │ │  │  Validation     │  │                  │
│ └─────────────┘ │  │                 │  │  Model Storage   │
└────────┬────────┘  └────────┬────────┘  └─────────┬────────┘
         │                    │                      │
         │                    │                      │
    ┌────▼────────────────────▼──────────────────────▼─────┐
    │            PostgreSQL (AWS RDS)                       │
    │  ┌─────────┐ ┌──────────┐ ┌────────────┐             │
    │  │Core DB  │ │IoT Data  │ │ML Metadata │             │
    │  │(Tables) │ │(Tables)  │ │(Tables)    │             │
    │  └─────────┘ └──────────┘ └────────────┘             │
    └───────────────────────────────────────────────────────┘

┌─────────────────────────────────────────┐  ┌────────────────┐
│    NOTIFICATION SERVICE                 │  │  EXTERNAL APIs │
│         (Node.js)                       │  │                │
│  ┌─────────────────────────────────┐   │  │ ┌────────────┐ │
│  │  Bull Queue (Redis)             │   │  │ │  Twilio    │ │
│  │  - SMS Jobs                     │◄──┼──┤►│  (SMS)     │ │
│  │  - Email Jobs                   │   │  │ └────────────┘ │
│  │  - Push Notification Jobs       │   │  │ ┌────────────┐ │
│  └─────────────────────────────────┘   │  │ │ SendGrid   │ │
└─────────────────────────────────────────┘  │ │ (Email)    │ │
                                             │ └────────────┘ │
┌──────────────────────────────────────────┐ │ ┌────────────┐ │
│     MONITORING & LOGGING                 │ │ │   FCM      │ │
│  - CloudWatch (AWS)                      │ │ │ (Push)     │ │
│  - Application Logs                      │ │ └────────────┘ │
│  - Performance Metrics                   │ └────────────────┘
│  - Error Tracking (Sentry)               │
└──────────────────────────────────────────┘

┌──────────────────────────────────────────┐
│        IoT DEVICES (Edge)                │
│  ┌──────────┐  ┌──────────┐             │
│  │ Sensor   │  │ Sensor   │  ... (N)    │
│  │ Humedad  │  │ Temp     │             │
│  └────┬─────┘  └────┬─────┘             │
│       │ MQTT        │ MQTT               │
│       └─────────────┴───────────► IoT   │
│              (TLS Encrypted)    Service │
└──────────────────────────────────────────┘
```

---

### 3.4 Decisiones Técnicas Específicas

#### **Base de Datos**
**Decisión:** PostgreSQL como BD principal  
**Razones:**
- ACID transactions para marketplace (pagos)
- PostGIS para geolocalización (fincas)
- Manejo eficiente de JSON (datos sensores)
- Consultas complejas con JOINs
- Open-source, sin costos licencia

**Alternativas rechazadas:**
- ❌ MongoDB: Dificulta transacciones ACID, menos eficiente para relaciones complejas
- ❌ MySQL: Sin extensión geoespacial tan robusta como PostGIS

#### **Comunicación Tiempo Real**
**Decisión:** WebSockets (Socket.io)  
**Razones:**
- Bidireccional (servidor puede push)
- Baja latencia
- Reconexión automática
- Fallback a long-polling

**Alternativas rechazadas:**
- ❌ Server-Sent Events: Unidireccional
- ❌ Polling: Ineficiente, alta latencia

#### **Protocolo IoT**
**Decisión:** MQTT sobre TLS  
**Razones:**
- Ligero (ideal para dispositivos con batería)
- Publish/Subscribe eficiente para múltiples sensores
- QoS levels (garantía de entrega)
- Estándar en IoT

**Alternativas rechazadas:**
- ❌ HTTP REST: Overhead mayor, no ideal para dispositivos low-power
- ❌ CoAP: Menos maduro, menor soporte

---

### 3.5 Estrategias de Escalabilidad

#### **Horizontal Scaling**
- **Core Backend:** Múltiples instancias detrás de load balancer
- **IoT Service:** Escala independiente según # sensores
- **ML Service:** GPU instances bajo demanda

#### **Vertical Scaling**
- **PostgreSQL:** RDS con auto-scaling storage
- **Redis:** ElastiCache con réplicas

#### **Caching Strategy**
- **L1 (In-Memory):** Datos de sesión (5 min TTL)
- **L2 (Redis):** Datos de sensores recientes (15 min TTL)
- **CDN:** Assets estáticos (imágenes, JS bundles)

#### **Database Optimization**
- Índices en columnas de búsqueda frecuente
- Particionamiento de tabla `lecturas_sensor` por fecha
- Read replicas para reportes analíticos

---

### 3.6 Seguridad

#### **Autenticación**
- JWT tokens con expiración 1h
- Refresh tokens (7 días)
- 2FA opcional para administradores

#### **Autorización**
- RBAC (Role-Based Access Control)
- Roles: Agricultor, Comprador, Admin
- Permisos granulares por endpoint

#### **Comunicación**
- TLS 1.3 en todos los endpoints
- MQTT sobre TLS
- API keys para servicios externos

#### **Data Protection**
- Passwords con bcrypt (10 rounds)
- Datos sensibles encriptados en BD (AES-256)
- Backups diarios encriptados

---

## 4. CONSECUENCIAS

### **Positivas**
- ✅ Desarrollo rápido del MVP
- ✅ Curva de aprendizaje manejable para el equipo
- ✅ Costos de infraestructura controlados
- ✅ Permite evolución hacia microservicios puros
- ✅ Tecnologías óptimas para cada componente crítico

### **Negativas**
- ⚠️ Base de datos compartida puede ser cuello de botella (mitigado con réplicas)
- ⚠️ Requiere disciplina para mantener módulos desacoplados
- ⚠️ Debugging distribuido más complejo que monolito puro

### **Riesgos y Mitigaciones**

| Riesgo | Impacto | Probabilidad | Mitigación |
|--------|---------|--------------|------------|
| Cuello botella en BD | Alto | Media | Read replicas, particionamiento, caché agresivo |
| Acoplamiento módulos | Medio | Media | Code reviews estrictos, contratos de interfaz |
| Falla IoT Service | Alto | Baja | Health checks, auto-restart, cola de mensajes |
| Latencia en ML predictions | Medio | Media | Pre-cómputo, caché de predicciones, modelos ligeros |

---

## 5. PLAN DE EVOLUCIÓN FUTURA

### **Fase 1 (MVP - Meses 0-3):**
- Arquitectura actual implementada

### **Fase 2 (Mes 4-6):**
- Separar Marketplace a servicio independiente
- Implementar Event Sourcing para auditoría

### **Fase 3 (Mes 7-12):**
- Migrar a Kubernetes para orquestación
- Service Mesh (Istio) para observabilidad
- Separar módulos core a microservicios

### **Fase 4 (Año 2):**
- Multi-región para baja latencia
- Serverless para funciones específicas (reportes)

---

## 6. APROBACIÓN

| Stakeholder | Rol | Decisión | Fecha | Firma |
|-------------|-----|----------|-------|-------|
| _________ | Tech Lead | ✅ Aprobado | 28/11/2025 | [Firma] |
| __________ | Project Manager | ✅ Aprobado | 28/11/2025 | [Firma] |
| __________ | Dev Backend Senior | ✅ Aprobado | 28/11/2025 | [Firma] |
| __________ | Data Scientist | ✅ Aprobado | 28/11/2025 | [Firma] |

---

**Documento ADR - Versión 1.0**  
**Última actualización:** Noviembre 28, 2025