
### **Estructura de Proyecto:**
```
talentflow/

├── backend/
│   ├── src/
│   │   ├── models/          # Entidades de base de datos
│   │   ├── controllers/     # Lógica de endpoints
│   │   ├── services/        # Lógica de negocio
│   │   ├── routes/          # Definición de rutas
│   │   ├── middleware/      # Auth, validación, etc.
│   │   ├── config/          # Configuración DB, AWS, etc.
│   │   ├── utils/           # Helpers y utilities
│   └── ├──types/           # TypeScript interfaces
├── frontend/
│   ├── src/
│   │   ├── components/      # Componentes reutilizables
│   │   ├── pages/          # Vistas/Pages
│   │   ├── store/          # Estado global (Redux)
│   │   ├── services/       # API calls
│   │   ├── hooks/          # Custom hooks
│   │   ├── utils/          # Helpers
│   └── ├── types/          # TypeScript types
├── infrastructure/
│   ├── terraform/
│   ├── docker/
│   └── ci-cd/
```

### **Servicios AWS Auto-gestionados:**
- **RDS PostgreSQL:** Base de datos managed
- **ElastiCache Redis:** Cache managed
- **S3:** Almacenamiento de archivos
- **ECS Fargate:** Contenedores sin gestionar servidores
- **ALB:** Load balancer
- **CloudFront:** CDN para frontend
- **Secrets Manager:** Gestión de secretos

