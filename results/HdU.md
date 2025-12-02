# Historias de Usuario - TalentFlow AI

## Priorización General
- **P0 (Must Have):** Funcionalidades críticas para el MVP
- **P1 (Should Have):** Funcionalidades importantes para primera versión completa  
- **P2 (Could Have):** Funcionalidades deseables para futuras iteraciones
- **P3 (Won't Have):** Funcionalidades para futuras versiones post-MVP

## Iconografía
- **📋** Gestión de documentos y candidaturas
- **🤝** Colaboración y trabajo en equipo  
- **⚙️** Automatización y eficiencia
- **🔒** Seguridad y administración
- **💰** Economía y pagos
- **🚀** Despliegue y DevOps
- **🆕** Creación de nuevos elementos
- **📢** Publicación y comunicación
- **⚡** Rapidez y eficiencia
- **👤** Perfiles de usuario
- **✅** Verificación y validación
- **👁️** Visibilidad y tracking
- **📊** Dashboards y métricas
- **📈** Seguimiento y progreso
- **📑** Informes y documentación
- **🗓️** Calendarios y programación
- **🧪** Pruebas y evaluaciones
- **💬** Comunicación y chat
- **👥** Reuniones y sesiones grupales
- **🔌** Integraciones y APIs
- **🎯** Scoring y matching
- **💡** Sugerencias e inteligencia
- **🤖** Automatización IA
- **🔄** Workflows y procesos
- **✉️** Email y comunicación
- **🎓** Coaching y desarrollo
- **🔮** Predicciones y analytics
- **🧠** Asistencia inteligente
- **🔍** Búsqueda y sourcing
- **👥** Gestión de usuarios
- **⚙️** Configuración
- **🌐** Internacionalización
- **🛡️** Seguridad y compliance
- **💳** Pagos y transacciones
- **🪙** Criptomonedas y tokens
- **🧾** Facturación y documentos
- **🎁** Recompensas y gamificación
- **⚠️** Alertas y problemas
- **🏆** Programas de lealtad
- **🌍** Internacional y cross-border
- **💻** Desarrollo y entornos
- **☁️** Cloud e infraestructura
- **🏗️** Producción y despliegue
- **💾** Backup y recuperación
- **🔐** Seguridad y secretos
- **📊** Monitoreo y métricas
---

## **Épica 1: 📋 Gestión de Candidaturas**

### **HdU 1.1: 🆕 Creación y Publicación de Candidaturas**
#### **Prioridad: P0** 
**Como** reclutador  
**Quiero** crear y publicar vacantes de empleo  
**Para** atraer candidatos a las posiciones abiertas

**Criterios de Aceptación:**
- Formulario con campos: título, descripción, ubicación, salario, tipo de contrato
- Estados: borrador, publicado, cerrado
- Definición de requisitos necesarios (Must) y deseables (Nice to Have) así como el nivel de experiencia
- Notificación a candidatos de nueva candidatura en función del estado de la candidatura

### **HdU 1.2: 📢 Publicación Multi-canal**
#### **Prioridad: P0** 
**Como** reclutador
**Quiero** publicar una vacante en múltiples canales simultáneamente
**Para** maximizar la visibilidad de la oferta

**Criterios de aceptación:**
- Publicación automática en portal de carreras de la empresa
- Integración con al menos 2 job boards populares (LinkedIn, Indeed, etc.)
- Seguimiento de clics y aplicaciones por canal
- Posibilidad de desactivar la publicación en canales específicos

### **HdU 1.3: 📄 Plantillas de Vacantes**
#### **Prioridad: P1** 
**Como** reclutador
**Quiero** crear y utilizar plantillas para vacantes similares
**Para** acelerar el proceso de creación de ofertas recurrentes

**Criterios de Aceptación:**
- Creación de plantillas a partir de vacantes existentes
- Biblioteca de plantillas por departamento o rol
- Personalización de campos específicos al usar una plantilla

### **HdU 1.4: ⚡ Aplicación "Zero-Click" para Candidatos**
#### **Prioridad: P0**
**Como** candidato  
**Quiero** aplicar a ofertas con un solo clic usando mi perfil de LinkedIn/GitHub  
**Para** evitar rellenar formularios repetitivos

**Criterios de Aceptación:**
- Autenticación OAuth con LinkedIn y GitHub
- Extracción automática de datos del perfil
- Previsualización de datos antes de enviar
- Confirmación de aplicación exitosa

### **HdU 1.5: 👤 Perfil de Candidato Enriquecido**
#### **Prioridad: P2**
**Como** candidato  
**Quiero** mantener un perfil completo y actualizado  
**Para** agilizar futuras aplicaciones

**Criterios de Aceptación:**
- Perfil único reutilizable
- Importación desde redes profesionales
- Verificación de skills
- Portfolio de proyectos

### **HdU 1.6: ✅ Verificación de Habilidades**
#### **Prioridad: P2**
**Como** candidato premium
**Quiero** verificar mis habilidades mediante pruebas certificadas
**Para** destacar frente a otros candidatos

**Criterios de aceptación:**
- Acceso a biblioteca de pruebas por habilidad
- Certificación visible en mi perfil
- Insignias verificables externamente
- Estadísticas de mi rendimiento comparado con otros

### **HdU 1.7: 👁️ Visibilidad Avanzada**
#### **Prioridad: P2**
**Como** candidato premium
**Quiero** saber qué empresas han visto mi perfil
**Para** entender mi atractivo en el mercado

**Criterios de aceptación:**
- Notificaciones cuando una empresa ve mi perfil
- Estadísticas de visualizaciones
- Información sobre empresas interesadas (sin datos de contacto)
- Comparación con otros perfiles similares

---

## **Épica 2: 🤝 Colaboración, Networking y Gestión del Proceso**

### **HdU 2.1: 📊 Panel de Control Unificado**
#### **Prioridad: P0**
**Como** reclutador  
**Quiero** un dashboard con vista 360° de todas las vacantes  
**Para** gestionar eficientemente múltiples procesos

**Criterios de Aceptación:**
- Vista Kanban por estados del proceso
- Métricas clave: tiempo promedio, scoring candidato
- Filtros avanzados por skills, experiencia, ubicación
- Búsqueda en tiempo real
- Vista detallada al hacer clic en un candidato

### **HdU 2.2: 📈 Portal de Seguimiento de Candidaturas**
#### **Prioridad: P1**
**Como** candidato
**Quiero** un panel donde ver el estado de todas mis aplicaciones
**Para** tener transparencia sobre el proceso de selección

**Criterios de aceptación:**
- Lista de aplicaciones con estado actual
- Timeline de cada aplicación con fechas clave
- Notificaciones automáticas de cambios de estado
- Posibilidad de retirar una aplicación

### **HdU 2.3: 📑 Informes Personalizables**
#### **Prioridad: P2**
**Como** gerente de RRHH premium
**Quiero** generar informes personalizados sobre el proceso de reclutamiento
**Para** presentar a la dirección y optimizar estrategias

**Criterios de aceptación:**
- Constructor de informes con arrastrar y soltar
- Guardado de plantillas de informes
- Programación de envío automático
- Diferentes formatos de exportación

### **HdU 2.4: 🗓️ Programación de Entrevistas**
#### **Prioridad: P1**
**Como** reclutador  
**Quiero** programar entrevistas considerando disponibilidad de todos  
**Para** evitar conflictos de horarios

**Criterios de Aceptación:**
- Integración con Google Calendar/Outlook
- Detección automática de huecos disponibles
- Envío automático de invitaciones
- Confirmaciones y recordatorios automáticos

### **HdU 2.5: 🧪 Evaluaciones Online**
#### **Prioridad: P2**
**Como** reclutador
**Quiero** enviar pruebas técnicas o de conocimiento a candidatos
**Para** evaluar sus capacidades antes de la entrevista

**Criterios de aceptación:**
- Biblioteca de pruebas por rol o habilidad
- Creación de pruebas personalizadas
- Límite de tiempo y calificación automática
- Resultados vinculados al perfil del candidato

### **HdU 2.6: 💬 Comentarios Colaborativos**
#### **Prioridad: P1**
**Como** reclutador
**Quiero** que los entrevistadores puedan dejar comentarios en perfiles de candidatos
**Para** facilitar la toma de decisiones en equipo

**Criterios de aceptación:**
- Sistema de comentarios tipo "Google Docs"
- Posibilidad de @mencionar a otros usuarios
- Calificación por competencias predefinidas
- Vista consolidada de todos los feedbacks

### **HdU 2.7: 💬 Canales de Comunicación por Candidatura**
#### **Prioridad: P1**
**Como** reclutador
**Quiero** un espacio de chat para cada candidatura
**Para** discutir candidatos con el equipo en tiempo real

**Criterios de aceptación:**
- Canal de chat asociado a cada vacante
- Notificaciones para @menciones
- Integración con Slack/Teams
- Historial de conversaciones searchable

### **HdU 2.8: 💬 Canales de Comunicación por Candidato**
#### **Prioridad: P2**
**Como** candidato premium
**Quiero** un espacio de chat con el reclutador
**Para** para discutir por menores de la candidatura

**Criterios de aceptación:**
- Canal de chat asociado a cada candidatura
- Notificaciones al reclutador

### **HdU 2.9: 👥 Sesiones de Debriefing**
#### **Prioridad: P2**
**Como** reclutador
**Quiero** organizar sesiones de feedback post-entrevista
**Para** consolidar opiniones y tomar decisiones

**Criterios de aceptación:**
- Creación de "salas" de debriefing por candidato
- Sistema de votación para decisión final
- Detección de discrepancias en evaluaciones
- Generación automática de resumen

### **HdU 2.10: 🔌 API**
#### **Prioridad: P2**
**Como** cliente premium
**Quiero** acceso a la API completa del sistema
**Para** integrar TalentFlow con nuestros sistemas internos

**Criterios de aceptación:**
- Documentación completa de la API
- SDK para lenguajes populares
- Límites de cuota elevados
- Soporte técnico prioritario

---

## **Épica 3: ⚙️ Automatizaciones y Eficiencia**

### **HdU 3.1: 📄 Parser de CV Avanzado**
#### **Prioridad: P1**
**Como** candidato
**Quiero** subir mi CV y que el sistema extraiga automáticamente mi información
**Para** agilizar mi proceso de aplicación

**Criterios de aceptación:**
- Soporte para formatos PDF, DOC y DOCX
- Extracción de: información de contacto, experiencia laboral, formación, habilidades
- Presentación de datos extraídos para confirmación o edición
- Almacenamiento del CV original para referencia

### **HdU 3.2: 🎯 Scoring de Candidatos**
#### **Prioridad: P1**
**Como** reclutador  
**Quiero** ver un score de matching para cada candidato  
**Para** priorizar la revisión de aplicaciones

**Criterios de Aceptación:**
- Algoritmo de matching semántico (no solo keywords)
- Score de 0-100 con desglose por categorías
- Detección de red flags
- Ordenamiento automático por relevancia
- Destacado de fortalezas y debilidades clave

### **HdU 3.3: 💡 Sugerencias en la candidatura**
#### **Prioridad: P2**
**Como** reclutador  
**Quiero** un sistema que mejore la descripción de la candidatura
**Para** hacerla más atractiva, elimine sesgos y la posicione en buscadores

**Criterios de Aceptación:**
- Propuesta de, al menos, tres opciones de mejora
- Keywords para posicionamiento SEO
- Infografía e iconografía

### **HdU 3.4: 🤖 Evaluador automático**
#### **Prioridad: P2**
**Como** reclutador  
**Quiero** un sistema que evalúe la prueba enviada a los candidatos
**Para** agilizar el proceso de aceptación del candidato

**Criterios de Aceptación:**
- Evaluación de la prueba de 0-10
- Revisión/Aceptación manual de la puntuación

### **HdU 3.5: 🔄 Workflows de Automatización**
#### **Prioridad: P2**
**Como** administrador de HR  
**Quiero** configurar reglas de automatización  
**Para** reducir tareas manuales repetitivas

**Criterios de Aceptación:**
- Editor visual de reglas "if-this-then-that"
- Triggers: nuevo candidato, cambio de estado, fecha límite
- Actions: enviar email, asignar tarea, cambiar estado
- Registro de ejecuciones

### **HdU 3.6: ✉️ Plantillas de comunicación**
#### **Prioridad: P2**
**Como** reclutador  
**Quiero** usar templates de email personalizables  
**Para** mantener comunicación constante con candidatos

**Criterios de Aceptación:**
- Biblioteca de templates predefinidos
- Variables dinámicas (nombre, puesto, empresa)
- Programación de envíos
- Tracking de aperturas y clicks

### **HdU 3.7: 🎓 Career Coach para Candidatos**
#### **Prioridad: P3**
**Como** candidato premium  
**Quiero** recibir recomendaciones personalizadas para mejorar mi perfil  
**Para** aumentar mis oportunidades de empleo

**Criterios de Aceptación:**
- Análisis de brechas vs ofertas deseadas
- Sugerencias de mejora de CV
- Preparación para entrevistas específicas
- Recomendaciones de skills a desarrollar

### **HdU 3.8: 🔮 Análisis Predictivos**
#### **Prioridad: P3**
**Como** reclutador
**Quiero** predicciones sobre tiempo de contratación y éxito de candidatos
**Para** optimizar mi estrategia de reclutamiento

**Criterios de aceptación:**
- Predicción de time-to-hire basada en histórico
- Identificación de candidatos con mayor probabilidad de éxito
- Análisis de factores que influyen en el éxito
- Métricas de calidad de contratación

### **HdU 3.9: 🧠 Asistente para Reclutadores**
#### **Prioridad: P2**
**Como** reclutador
**Quiero** un asistente que sugiera próximas acciones basadas en patrones
**Para** optimizar mi flujo de trabajo

**Criterios de aceptación:**
- Sugerencias contextuales basadas en estado actual
- Recomendación de candidatos para revisar prioritariamente
- Detección de cuellos de botella en el proceso
- Insights sobre qué acciones han funcionado históricamente

### **HdU 3.10: 🔍 Sourcing Proactivo**
#### **Prioridad: P2**
**Como** reclutador premium
**Quiero** que la IA busque candidatos pasivos para mis vacantes
**Para** encontrar talento que no está buscando activamente

**Criterios de aceptación:**
- Búsqueda en bases de datos externas (LinkedIn, GitHub)
- Clasificación de candidatos encontrados
- Herramientas de contacto directo
- Integración con el proceso principal

---

## **Épica 4: 🔒 Seguridad y Administración**

### **HdU 4.1: 👥 Gestión de Usuarios y Permisos**
#### **Prioridad: P0**
**Como** administrador  
**Quiero** gestionar usuarios y sus permisos  
**Para** controlar el acceso a la plataforma

**Criterios de Aceptación:**
- Roles predefinidos: admin, reclutador, manager, candidato
- Permisos granulares por módulo y acción
- Gestión de equipos y jerarquías
- Invitación por email
- Auditoría de accesos

### **HdU 4.2: ⚙️ Configuración de la Plataforma**
#### **Prioridad: P1**
**Como** administrador
**Quiero** personalizar la configuración general del sistema
**Para** adaptarlo a las necesidades de mi empresa

**Criterios de aceptación:**
- Configuración de branding (logo, colores)
- Personalización de estados del proceso de selección
- Configuración de integraciones externas
- Gestión de plantillas de comunicación

### **HdU 4.3: 🌐 Internacionalización**
#### **Prioridad: P1**
**Como** administrador
**Quiero** que la plataforma sea multi idioma
**Para** adaptarlo a las necesidades de mi empresa

**Criterios de aceptación:**
- Gestión de diccionario de idiomas
- Al menos, dos idiomas Español e Inglés

### **HdU 4.4: 🛡️ Cumplimiento GDPR y Privacidad**
#### **Prioridad: P0**
**Como** administrador  
**Quiero** gestionar el consentimiento y datos personales  
**Para** cumplir con regulaciones de privacidad

**Criterios de Aceptación:**
- Gestión de consentimientos
- Exportación y eliminación de datos
- Políticas de retención automática
- Logs de procesamiento de datos

---

## **Épica 5: 💰 Economics & TalentCoin**

### **HdU 5.1: 💳 Sistema de Pagos Multi-Modal**
#### **Prioridad: P0**
**Como** usuario (empresa o candidato)  
**Quiero** poder pagar usando múltiples métodos  
**Para** tener flexibilidad en mis transacciones

**Criterios de Aceptación:**
- Integración con Stripe para tarjetas y bancos tradicionales
- Integración con PayPal para pagos internacionales
- Soporte para principales criptomonedas (BTC, ETH, USDT)
- Conversión automática de divisas
- Gestión de comisiones por método de pago
- Detección automática de fraudes

### **HdU 5.2: 🪙 Implementación de TalentCoin**
#### **Prioridad: P1**
**Como** plataforma  
**Quiero** implementar una criptomoneda propia (TalentCoin)  
**Para** crear un ecosistema económico interno y fomentar la lealtad

**Criterios de Aceptación:**
- Smart Contract ERC-20 en Ethereum/Polygon
- Wallet integrado para cada usuario
- Sistema de staking para beneficios premium
- Programa de recompensas por actividades (aplicar, referir, completar perfil)
- Conversión bidireccional TalentCoin ↔ Fiat
- Dashboard de balance y transacciones

### **HdU 5.3: 🔄 Suscripciones Recurrentes**
#### **Prioridad: P1**
**Como** usuario premium  
**Quiero** gestionar suscripciones recurrentes con flexibilidad  
**Para** mantener acceso continuo a features premium

**Criterios de Aceptación:**
- Diferentes ciclos de facturación (mensual, trimestral, anual)
- Upgrade/downgrade de plan en cualquier momento
- Facturación prorrateada automática
- Recordatorios pre-renewal
- Pausa temporal de suscripciones
- Cancelación con período de gracia

### **HdU 5.4: 🧾 Facturación Electrónica VeriFactu**
#### **Prioridad: P0**
**Como** empresa cliente  
**Quiero** recibir facturas electrónicas compliant con VeriFactu  
**Para** cumplir con obligaciones fiscales

**Criterios de Aceptación:**
- Generación automática de CFDI 4.0
- Sellado digital con certificado SAT
- Timbre automático con PAC autorizado
- Validación de RFCs contra SAT
- Catálogos de productos/servicios SAT
- Repository de facturas emitidas con QR de validación

### **HdU 5.5: 🎁 Sistema de Recompensas con TalentCoin**
#### **Prioridad: P2**
**Como** usuario activo  
**Quiero** ganar TalentCoins por usar la plataforma  
**Para** acceder a beneficios sin costo adicional

**Criterios de Aceptación:**
- Recompensas por: aplicación completada (+10 TC)
- Recompensas por: perfil 100% completo (+25 TC)
- Recompensas por: referir amigos (+50 TC por referral activo)
- Recompensas por: feedback post-entrevista (+15 TC)
- Burn mechanism: quemar TC para features premium
- Leaderboard de usuarios más activos

### **HdU 5.6: ⚠️ Gestión de Impagos y Recobros**
#### **Prioridad: P1**
**Como** administrador financiero  
**Quiero** gestionar automáticamente los impagos  
**Para** minimizar pérdidas y mantener salud financiera

**Criterios de Aceptación:**
- Detección automática de pagos fallidos
- Reintentos inteligentes (3, 7, 15 días)
- Notificaciones escalonadas al usuario
- Suspensión automática de servicios por impago
- Reportes de morosidad
- Integración con servicios de cobranza

### **HdU 5.7: 📈 Dashboard Financiero Empresas**
#### **Prioridad: P2**
**Como** empresa cliente  
**Quiero** un dashboard completo de mis finanzas en la plataforma  
**Para** controlar gastos y optimizar inversión en reclutamiento

**Criterios de Aceptación:**
- Resumen de gastos mensuales/trimestrales/anuales
- ROI por canal de contratación
- Coste por contratación (CPH) desglosado
- Proyecciones de gastos futuros
- Alertas de presupuesto
- Exportación de datos para contabilidad

### **HdU 5.8: 🏆 Programa de Lealtad Corporativo**
#### **Prioridad: P2**
**Como** empresa cliente frecuente  
**Quiero** acceder a descuentos y beneficios por volumen  
**Para** optimizar mi inversión en reclutamiento

**Criterios de Aceptación:**
- Descuentos escalonados por volumen de contrataciones
- TalentCoins bonus por pagos anuales anticipados
- Acceso early a nuevas features
- Soporte prioritario
- Programa de referidos B2B

### **HdU 5.9: 🌍 Pagos Cross-Border Optimizados**
#### **Prioridad: P3**
**Como** usuario internacional  
**Quiero** pagar y recibir pagos de forma optimizada  
**Para** evitar altas comisiones cambiarias

**Criterios de Aceptación:**
- Conversión automática a moneda local
- Integración con Wise para transferencias internacionales
- Stablecoins para pagos cross-border (USDC, DAI)
- Transparency en comisiones de conversión
- Soporte multi-moneda en facturación

### **HdU 5.10: 🛡️ Seguridad y Compliance Financiero**
#### **Prioridad: P1**
**Como** compliance officer  
**Quiero** garantizar cumplimiento regulatorio  
**Para** operar legalmente en múltiples jurisdicciones

**Criterios de Aceptación:**
- KYC/AML para transacciones grandes
- Reportes automáticos para autoridades fiscales
- Audit trail completo de todas las transacciones
- Seguro de custodia para criptoactivos
- Certificación PCI DSS para datos de pago
- Encriptación end-to-end de datos financieros

---

## **Épica 6: 🚀 Despliegue y DevOps**

### **HdU 6.1: 💻 Entorno de Desarrollo Local**
#### **Prioridad: P0**
**Como** desarrollador  
**Quiero** tener un entorno local reproducible  
**Para** desarrollar y probar features eficientemente

**Criterios de Aceptación:**
- Docker Compose con todos los servicios
- Base de datos con datos de prueba
- Scripts de inicialización automática
- Documentación clara de setup
- Integración con herramientas de desarrollo (IDEs)

### **HdU 6.2: 🔄 Pipeline CI/CD**
#### **Prioridad: P0**
**Como** ingeniero DevOps  
**Quiero** un pipeline automatizado de integración y despliegue  
**Para** garantizar entregas rápidas y seguras

**Criterios de Aceptación:**
- Build automático en cada commit
- Tests unitarios y de integración
- Análisis de seguridad estático (SAST)
- Despliegue automático a staging
- Despliegue manual a producción con aprobación

### **HdU 6.3: ☁️ Infraestructura como Código (AWS)**
#### **Prioridad: P1**
**Como** arquitecto cloud  
**Quiero** definir toda la infraestructura como código  
**Para** tener entornos consistentes y reproducibles

**Criterios de Aceptación:**
- Terraform/CloudFormation para todos los recursos AWS
- Módulos reutilizables por entorno
- Configuración de networking y seguridad
- Documentación de la arquitectura

**Servicios AWS Clave:**
- **Compute:** ECS Fargate, EKS, Lambda
- **Base de datos:** Aurora PostgreSQL, DynamoDB
- **Almacenamiento:** S3, EFS
- **Networking:** VPC, ALB, CloudFront
- **Seguridad:** IAM, WAF, Shield
- **Monitoring:** CloudWatch, X-Ray
- **Logs:** ELK

### **HdU 6.4: 🏗️ Despliegue en Producción**
#### **Prioridad: P2**
**Como** ingeniero de operaciones  
**Quiero** desplegar la aplicación en un entorno productivo seguro y escalable  
**Para** servir a usuarios reales

**Criterios de Aceptación:**
- Configuración de alta disponibilidad (multi-AZ)
- Auto-scaling basado en métricas
- Backup automático de bases de datos
- SSL/TLS termination
- WAF y protección DDoS
- Monitoring y alerting

### **HdU 6.5: 💾 Backup y Disaster Recovery**
#### **Prioridad: P3**
**Como** administrador del sistema  
**Quiero** tener un plan de backup y recuperación  
**Para** garantizar la continuidad del negocio

**Criterios de Aceptación:**
- Backup automático diario de bases de datos
- Replicación cross-region para datos críticos
- Procedimiento documentado de recovery
- Tests periódicos de recuperación
- RTO/RPO definidos y medidos

### **HdU 6.6: 🔐 Gestión de Secretos y Configuración**
#### **Prioridad: P1**
**Como** administrador de sistemas
**Quiero** un sistema seguro para gestionar secretos y configuración
**Para** proteger la información sensible

**Criterios de aceptación:**
- Uso de AWS Secrets Manager para credenciales
- Variables de entorno por entorno (dev, staging, prod)
- Rotación automática de secretos
- Auditoría de acceso a secretos

### **HdU 6.7: 📊 Monitoreo y Alertas**
#### **Prioridad: P2**
**Como** administrador de sistemas
**Quiero** un sistema completo de monitoreo y alertas
**Para** detectar y resolver problemas rápidamente

**Criterios de aceptación:**
- Dashboard con métricas clave del sistema
- Alertas configuradas para eventos críticos
- Integración con PagerDuty o similar para incidentes
- Sistema de tracing distribuido (X-Ray)

---

