# PLAN DE TRABAJO - WBS Y CRONOGRAMA
## Sistema de Gestión Inteligente de Cultivos con IoT (SGIC-IoT)

---

## 1. WORK BREAKDOWN STRUCTURE (WBS)

### **1.0 PROYECTO SGIC-IoT**

#### **1.1 INICIACIÓN Y PLANIFICACIÓN**
- 1.1.1 Kick-off meeting con stakeholders
- 1.1.2 Definición de alcance detallado
- 1.1.3 Análisis de requisitos
- 1.1.4 Estudio de factibilidad técnica
- 1.1.5 Configuración de entorno de desarrollo
- 1.1.6 Creación de repositorios Git

#### **1.2 ANÁLISIS Y DISEÑO**
- **1.2.1 Modelado de Requisitos**
  - 1.2.1.1 Especificación de requisitos funcionales
  - 1.2.1.2 Especificación de requisitos no funcionales
  - 1.2.1.3 Casos de uso detallados
  - 1.2.1.4 Historias de usuario (Product Backlog)

- **1.2.2 Diseño de Arquitectura**
  - 1.2.2.1 Definición de arquitectura de microservicios
  - 1.2.2.2 Diagrama de componentes
  - 1.2.2.3 Diagrama de despliegue
  - 1.2.2.4 Selección de stack tecnológico

- **1.2.3 Modelado de Datos**
  - 1.2.3.1 Diagrama de clases
  - 1.2.3.2 Modelo entidad-relación
  - 1.2.3.3 Normalización de base de datos (3FN)
  - 1.2.3.4 Diccionario de datos

- **1.2.4 Diseño de Interfaz**
  - 1.2.4.1 Wireframes de pantallas principales
  - 1.2.4.2 Prototipos de baja fidelidad
  - 1.2.4.3 Prototipos de alta fidelidad
  - 1.2.4.4 Guía de estilos y design system

#### **1.3 DESARROLLO - SPRINT 1 (Semanas 1-2)**
- **1.3.1 Backend - Fundamentos**
  - 1.3.1.1 Configuración servidor Node.js/Express
  - 1.3.1.2 Configuración base de datos PostgreSQL
  - 1.3.1.3 API de autenticación (JWT)
  - 1.3.1.4 Middleware de seguridad

- **1.3.2 Frontend - Base**
  - 1.3.2.1 Setup proyecto React
  - 1.3.2.2 Configuración Redux Toolkit
  - 1.3.2.3 Componentes de login/registro
  - 1.3.2.4 Sistema de enrutamiento

#### **1.4 DESARROLLO - SPRINT 2 (Semanas 3-4)**
- **1.4.1 Módulo de Gestión de Fincas**
  - 1.4.1.1 API REST para fincas y lotes
  - 1.4.1.2 CRUD de fincas (Frontend)
  - 1.4.1.3 Integración Google Maps
  - 1.4.1.4 Gestión de lotes por finca

- **1.4.2 Módulo IoT - Fase 1**
  - 1.4.2.1 Configuración broker MQTT (Mosquitto)
  - 1.4.2.2 Servicio de ingesta de datos
  - 1.4.2.3 API endpoints para datos de sensores
  - 1.4.2.4 Almacenamiento en base de datos

#### **1.5 DESARROLLO - SPRINT 3 (Semanas 5-6)**
- **1.5.1 Dashboard de Monitoreo**
  - 1.5.1.1 Componentes de visualización (gráficos)
  - 1.5.1.2 Dashboard en tiempo real con WebSockets
  - 1.5.1.3 Tarjetas de estado por lote
  - 1.5.1.4 Indicadores KPI principales

- **1.5.2 Sistema de Alertas**
  - 1.5.2.1 Motor de reglas de negocio
  - 1.5.2.2 Servicio de notificaciones
  - 1.5.2.3 Integración SMS (Twilio)
  - 1.5.2.4 Push notifications

#### **1.6 DESARROLLO - SPRINT 4 (Semanas 7-8)**
- **1.6.1 Módulo IA - Riego Inteligente**
  - 1.6.1.1 Recolección dataset histórico
  - 1.6.1.2 Entrenamiento modelo ML (Python)
  - 1.6.1.3 API de predicciones
  - 1.6.1.4 Interfaz de recomendaciones

- **1.6.2 Analítica y Reportes**
  - 1.6.2.1 Gráficos históricos
  - 1.6.2.2 Comparativas entre lotes
  - 1.6.2.3 Exportación de datos (CSV/Excel)
  - 1.6.2.4 Reporte de consumo de agua

#### **1.7 DESARROLLO - SPRINT 5 (Semanas 9-10)**
- **1.7.1 Marketplace - Backend**
  - 1.7.1.1 API de productos
  - 1.7.1.2 Sistema de cotizaciones
  - 1.7.1.3 Gestión de usuarios compradores
  - 1.7.1.4 Sistema de calificaciones

- **1.7.2 Marketplace - Frontend**
  - 1.7.2.1 Catálogo de productos
  - 1.7.2.2 Buscador y filtros
  - 1.7.2.3 Formulario de cotización
  - 1.7.2.4 Panel de vendedor

#### **1.8 DESARROLLO - SPRINT 6 (Semanas 11-12)**
- **1.8.1 Aplicación Móvil Android**
  - 1.8.1.1 Setup React Native
  - 1.8.1.2 Pantallas principales
  - 1.8.1.3 Sincronización offline
  - 1.8.1.4 Notificaciones push

- **1.8.2 Optimizaciones**
  - 1.8.2.1 Caché con Redis
  - 1.8.2.2 Optimización de consultas SQL
  - 1.8.2.3 Lazy loading frontend
  - 1.8.2.4 Compresión de assets

#### **1.9 PRUEBAS Y QA**
- **1.9.1 Pruebas Unitarias**
  - 1.9.1.1 Backend (Jest)
  - 1.9.1.2 Frontend (React Testing Library)
  - 1.9.1.3 Cobertura mínima 80%

- **1.9.2 Pruebas de Integración**
  - 1.9.2.1 API endpoints
  - 1.9.2.2 Flujos end-to-end
  - 1.9.2.3 Integración con sensores IoT

- **1.9.3 Pruebas de Usuario (UAT)**
  - 1.9.3.1 Testing con agricultores piloto
  - 1.9.3.2 Recolección de feedback
  - 1.9.3.3 Ajustes de usabilidad

- **1.9.4 Pruebas de Seguridad**
  - 1.9.4.1 Penetration testing
  - 1.9.4.2 Auditoría de vulnerabilidades
  - 1.9.4.3 Revisión de cumplimiento GDPR

#### **1.10 DESPLIEGUE**
- **1.10.1 Infraestructura Cloud**
  - 1.10.1.1 Configuración EC2/RDS en AWS
  - 1.10.1.2 Setup de dominio y SSL
  - 1.10.1.3 Configuración CDN
  - 1.10.1.4 Monitoreo con CloudWatch

- **1.10.2 Deployment**
  - 1.10.2.1 Pipeline CI/CD
  - 1.10.2.2 Deploy backend
  - 1.10.2.3 Deploy frontend
  - 1.10.2.4 Publicación app en Play Store

#### **1.11 CIERRE Y DOCUMENTACIÓN**
- 1.11.1 Documentación técnica
- 1.11.2 Manual de usuario
- 1.11.3 Videos tutoriales
- 1.11.4 Capacitación a usuarios finales
- 1.11.5 Transferencia de conocimiento
- 1.11.6 Lecciones aprendidas

---

## 2. CRONOGRAMA DEL PROYECTO

### **FASE 1: INICIACIÓN (Semana 0)**
| ID | Actividad | Duración | Inicio | Fin | Responsable |
|----|-----------|----------|--------|-----|-------------|
| 1.1.1 | Kick-off meeting | 2h | Lun 01 | Lun 01 | Project Manager |
| 1.1.2 | Definición alcance | 4h | Lun 01 | Mar 02 | BA + PM |
| 1.1.3 | Análisis requisitos | 8h | Mar 02 | Jue 04 | Business Analyst |
| 1.1.4 | Estudio factibilidad | 4h | Jue 04 | Vie 05 | Tech Lead |
| 1.1.5 | Setup entornos dev | 4h | Vie 05 | Vie 05 | DevOps |
| 1.1.6 | Repos Git | 2h | Vie 05 | Vie 05 | Tech Lead |

### **FASE 2: ANÁLISIS Y DISEÑO (Semanas 1-2)**
| ID | Actividad | Duración | Inicio | Fin | Responsable | Predecesora |
|----|-----------|----------|--------|-----|-------------|-------------|
| 1.2.1 | Casos de uso | 16h | Lun 08 | Mié 10 | BA | 1.1.3 |
| 1.2.2 | Historias usuario | 8h | Mié 10 | Jue 11 | BA | 1.2.1 |
| 1.2.3 | Arquitectura | 12h | Jue 11 | Lun 15 | Arquitecto | 1.1.4 |
| 1.2.4 | Diagrama componentes | 8h | Lun 15 | Mar 16 | Arquitecto | 1.2.3 |
| 1.2.5 | Diagrama clases | 12h | Mar 16 | Jue 18 | Dev Backend | 1.2.1 |
| 1.2.6 | Modelo BD | 10h | Jue 18 | Vie 19 | DB Admin | 1.2.5 |
| 1.2.7 | Wireframes | 16h | Lun 08 | Mié 10 | UX Designer | 1.2.1 |
| 1.2.8 | Prototipos UI | 20h | Mié 10 | Vie 12 | UI Designer | 1.2.7 |

### **FASE 3: DESARROLLO MVP (Semanas 3-8) - 6 Sprints x 1 semana**

#### **SPRINT 1: Fundamentos (Semana 3)**
| Tarea | Horas | Responsable | Status |
|-------|-------|-------------|--------|
| Setup backend Node.js | 4h | Dev Backend 1 | ⬜ |
| Config PostgreSQL | 4h | DB Admin | ⬜ |
| Sistema autenticación | 12h | Dev Backend 1 | ⬜ |
| Setup React + Redux | 6h | Dev Frontend 1 | ⬜ |
| Pantallas login/registro | 10h | Dev Frontend 1 | ⬜ |
| Testing unitario | 4h | QA | ⬜ |
| **TOTAL SPRINT 1** | **40h** | | |

#### **SPRINT 2: Gestión Fincas + IoT Base (Semana 4)**
| Tarea | Horas | Responsable | Status |
|-------|-------|-------------|--------|
| API fincas/lotes | 10h | Dev Backend 1 | ⬜ |
| CRUD fincas frontend | 12h | Dev Frontend 1 | ⬜ |
| Integración Google Maps | 8h | Dev Frontend 2 | ⬜ |
| Broker MQTT setup | 6h | Dev IoT | ⬜ |
| Servicio ingesta datos | 10h | Dev Backend 2 | ⬜ |
| Testing | 4h | QA | ⬜ |
| **TOTAL SPRINT 2** | **50h** | | |

#### **SPRINT 3: Dashboard Monitoreo (Semana 5)**
| Tarea | Horas | Responsable | Status |
|-------|-------|-------------|--------|
| API datos sensores | 8h | Dev Backend 2 | ⬜ |
| WebSockets real-time | 10h | Dev Backend 1 | ⬜ |
| Componentes gráficos | 12h | Dev Frontend 1 | ⬜ |
| Dashboard completo | 14h | Dev Frontend 2 | ⬜ |
| Sistema alertas backend | 8h | Dev Backend 2 | ⬜ |
| Testing | 6h | QA | ⬜ |
| **TOTAL SPRINT 3** | **58h** | | |

#### **SPRINT 4: Alertas & IA Básica (Semana 6)**
| Tarea | Horas | Responsable | Status |
|-------|-------|-------------|--------|
| Motor reglas alertas | 12h | Dev Backend 1 | ⬜ |
| Integración SMS/Email | 8h | Dev Backend 2 | ⬜ |
| Push notifications | 6h | Dev Frontend 1 | ⬜ |
| Dataset para ML | 8h | Data Scientist | ⬜ |
| Modelo riego básico | 16h | Data Scientist | ⬜ |
| Testing | 6h | QA | ⬜ |
| **TOTAL SPRINT 4** | **56h** | | |

#### **SPRINT 5: IA Avanzada & Analítica (Semana 7)**
| Tarea | Horas | Responsable | Status |
|-------|-------|-------------|--------|
| API predicciones | 10h | Dev Backend 2 | ⬜ |
| Interfaz recomendaciones | 10h | Dev Frontend 1 | ⬜ |
| Gráficos históricos | 12h | Dev Frontend 2 | ⬜ |
| Exportación datos | 8h | Dev Backend 1 | ⬜ |
| Mejora modelo IA | 10h | Data Scientist | ⬜ |
| Testing | 6h | QA | ⬜ |
| **TOTAL SPRINT 5** | **56h** | | |

#### **SPRINT 6: Marketplace (Semana 8)**
| Tarea | Horas | Responsable | Status |
|-------|-------|-------------|--------|
| API productos | 12h | Dev Backend 1 | ⬜ |
| Sistema cotizaciones | 10h | Dev Backend 2 | ⬜ |
| Catálogo frontend | 14h | Dev Frontend 1 | ⬜ |
| Buscador/filtros | 10h | Dev Frontend 2 | ⬜ |
| Panel vendedor | 8h | Dev Frontend 1 | ⬜ |
| Testing | 6h | QA | ⬜ |
| **TOTAL SPRINT 6** | **60h** | | |

### **FASE 4: APP MÓVIL (Semanas 9-10)**
| Actividad | Duración | Responsable |
|-----------|----------|-------------|
| Setup React Native | 1 día | Dev Mobile |
| Pantallas principales | 3 días | Dev Mobile |
| Integración APIs | 2 días | Dev Mobile |
| Sincronización offline | 2 días | Dev Mobile |
| Testing en dispositivos | 2 días | QA Mobile |

### **FASE 5: TESTING & QA (Semanas 11-12)**
| Actividad | Duración | Responsable |
|-----------|----------|-------------|
| Pruebas unitarias completas | 3 días | QA + Devs |
| Pruebas integración | 2 días | QA |
| UAT con usuarios piloto | 3 días | PM + BA |
| Penetration testing | 2 días | Security Expert |
| Corrección de bugs | 2 días | Todos |

### **FASE 6: DESPLIEGUE (Semana 13)**
| Actividad | Duración | Responsable |
|-----------|----------|-------------|
| Setup AWS infraestructura | 1 día | DevOps |
| Config CI/CD pipeline | 1 día | DevOps |
| Deploy backend/frontend | 0.5 día | DevOps |
| Deploy app Play Store | 1 día | Dev Mobile |
| Monitoreo y validación | 1 día | DevOps + QA |

### **FASE 7: CIERRE (Semana 14)**
| Actividad | Duración | Responsable |
|-----------|----------|-------------|
| Documentación técnica | 2 días | Tech Lead |
| Manual de usuario | 2 días | BA |
| Videos tutoriales | 1 día | UX Designer |
| Capacitación usuarios | 2 días | PM + BA |
| Retrospectiva final | 0.5 día | Todos |

---

## 3. ASIGNACIÓN DE ROLES Y RESPONSABILIDADES

### **EQUIPO CORE**

| Rol | Nombre | Responsabilidades Principales | Dedicación |
|-----|--------|-------------------------------|------------|
| **Project Manager** | María González | Planificación, seguimiento, stakeholders | 100% |
| **Tech Lead / Arquitecto** | Carlos Mendoza | Decisiones técnicas, arquitectura, code reviews | 100% |
| **Business Analyst** | Laura Ramírez | Requisitos, casos de uso, UAT | 80% |
| **Dev Backend Senior** | Juan Pérez | APIs, microservicios, base datos | 100% |
| **Dev Backend Junior** | Andrea López | Soporte backend, IoT integration | 100% |
| **Dev Frontend Senior** | David Silva | React, Redux, componentes UI | 100% |
| **Dev Frontend Junior** | Camila Torres | Maquetación, componentes básicos | 100% |
| **Data Scientist** | Roberto Gómez | Modelos ML, análisis de datos | 50% |
| **UX/UI Designer** | Sofia Martínez | Prototipos, diseño interfaz | 60% |
| **QA Engineer** | Luis Fernández | Testing, automatización, calidad | 100% |
| **DevOps Engineer** | Miguel Ángel Ruiz | Infraestructura, CI/CD, monitoreo | 60% |

### **EQUIPO EXTENDIDO**

| Rol | Responsabilidad | Dedicación |
|-----|----------------|------------|
| **DB Administrator** | Modelado BD, optimización | 30% |
| **Security Expert** | Auditorías de seguridad | 20% |
| **Mobile Developer** | App Android React Native | 100% (Sem 9-10) |

---

## 4. MATRIZ RACI

| Actividad | PM | Tech Lead | BA | Backend | Frontend | QA | DevOps |
|-----------|----|-----------|----|---------|----------|----|----|
| Análisis requisitos | A | C | R | I | I | I | - |
| Arquitectura | A | R | C | C | C | - | C |
| Desarrollo backend | I | A | - | R | - | C | I |
| Desarrollo frontend | I | A | - | - | R | C | - |
| Modelado BD | I | R | I | R | - | - | I |
| Testing | A | C | I | I | I | R | I |
| Despliegue | A | C | - | I | I | I | R |
| Documentación | A | R | C | C | C | I | I |

**Leyenda:**
- R: Responsible (Ejecuta)
- A: Accountable (Responsable final)
- C: Consulted (Consultado)
- I: Informed (Informado)

---

## 5. HITOS PRINCIPALES (MILESTONES)

| # | Hito | Fecha Objetivo | Entregables |
|---|------|----------------|-------------|
| M1 | Análisis y Diseño Completo | Semana 2 | Casos de uso, diagramas, prototipos |
| M2 | MVP Backend Funcional | Semana 5 | APIs, base datos, integración IoT |
| M3 | Dashboard en Producción | Semana 7 | Web app con monitoreo real-time |
| M4 | IA Operativa | Semana 8 | Predicciones de riego funcionando |
| M5 | App Móvil Beta | Semana 10 | App Android lista para testing |
| M6 | UAT Exitoso | Semana 12 | Aprobación de usuarios piloto |
| M7 | Go-Live | Semana 13 | Sistema en producción |
| M8 | Cierre de Proyecto | Semana 14 | Documentación y capacitación |

---

## 6. GESTIÓN DE RIESGOS - PLAN DE RESPUESTA

| Riesgo | Plan de Respuesta | Responsable | Trigger |
|--------|-------------------|-------------|---------|
| Retraso en desarrollo | Priorizar backlog, reducir scope | PM | 20% desviación cronograma |
| Incompatibilidad sensores | Desarrollar adaptadores MQTT | Tech Lead | Prueba fallida integración |
| Baja adopción usuarios | Sesiones capacitación adicionales | BA | <50% uso en piloto |
| Bugs críticos | Hotfix team dedicado | Tech Lead | Bug severity=critical |
| Sobrecosto cloud | Optimizar consultas, caché | DevOps | >$700 USD/mes |

---

## 7. COMUNICACIÓN Y REPORTES

### **Reuniones Recurrentes:**
- **Daily Stand-up:** Lun-Vie 9:00 AM (15 min) - Todo el equipo
- **Sprint Planning:** Lunes inicio sprint (2h) - Todo el equipo
- **Sprint Review:** Viernes fin sprint (1h) - Equipo + Stakeholders
- **Sprint Retrospective:** Viernes fin sprint (1h) - Todo el equipo
- **Status Meeting con Cliente:** Cada 2 semanas (1h) - PM + BA

### **Reportes:**
- **Reporte Semanal:** Enviado viernes 5PM (PM)
- **Dashboard Jira:** Actualización diaria (Todos)
- **Burndown Chart:** Por sprint (PM)

---

## 8. RECURSOS Y PRESUPUESTO

### **Recursos Humanos:**
- Total horas estimadas: **1,840 horas**
- Costo promedio: $20 USD/hora
- **Subtotal RRHH:** $36,800 USD

### **Infraestructura y Herramientas:**
- AWS (3 meses): $1,500 USD
- Licencias software: $600 USD
- Dispositivos testing: $800 USD
- **Subtotal Infra:** $2,900 USD

### **PRESUPUESTO TOTAL:** **$39,700 USD**

---

## 9. CRITERIOS DE ÉXITO

✅ Entregas a tiempo en 90% de sprints  
✅ 0 bugs críticos en producción  
✅ Cobertura de testing > 80%  
✅ Satisfacción cliente > 8/10  
✅ Reducción agua 25% validada en piloto  
✅ 50+ usuarios activos en primer mes  

---

**Elaborado por:** _________ - Project Manager  
**Revisado por:** _________ - Tech Lead  
**Aprobado por:** [Pendiente]  
**Fecha:** Noviembre 28, 2025  
**Versión:** 1.0