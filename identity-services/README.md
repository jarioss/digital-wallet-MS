# Digital Wallet - Identity Services

Servicio de identidad para el sistema de billetera digital desarrollado con Spring Boot.

## 🚀 Características

- **Spring Boot 3.5.7** con Java 21
- **Spring Security** para autenticación y autorización
- **Spring Data JPA** para persistencia de datos
- **PostgreSQL** como base de datos
- **Lombok** para reducir código boilerplate
- **Maven** como gestor de dependencias

## 📋 Prerrequisitos

- Java 21 o superior
- Maven 3.6 o superior
- PostgreSQL 12 o superior

## 🛠️ Configuración del entorno

### 1. Configurar Java
```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-21.0.2"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
```

### 2. Ejecutar script de configuración
```powershell
.\setup-dev.ps1
```

### 3. Configurar PostgreSQL
1. Instalar PostgreSQL
2. Crear base de datos:
   ```sql
   CREATE DATABASE digital_wallet_identity;
   CREATE DATABASE digital_wallet_identity_dev;
   ```

## 🏃‍♂️ Ejecutar la aplicación

### Desarrollo
```bash
mvn spring-boot:run -Dspring-boot.run.profiles=dev
```

### Producción
```bash
mvn spring-boot:run -Dspring-boot.run.profiles=prod
```

### Compilar
```bash
mvn clean compile
```

### Ejecutar tests
```bash
mvn test
```

## 📁 Estructura del proyecto

```
src/
├── main/
│   ├── java/
│   │   └── com/digitalwallet/identity/
│   │       └── IdentityServicesApplication.java
│   └── resources/
│       ├── application.properties
│       ├── application-dev.properties
│       └── application-prod.properties
└── test/
    └── java/
        └── com/digitalwallet/identity/
            └── IdentityServicesApplicationTests.java
```

## 🔧 Configuración

### Variables de entorno (Producción)
- `DB_URL`: URL de la base de datos
- `DB_USERNAME`: Usuario de la base de datos
- `DB_PASSWORD`: Contraseña de la base de datos
- `ADMIN_USERNAME`: Usuario administrador
- `ADMIN_PASSWORD`: Contraseña del administrador
- `ADMIN_ROLES`: Roles del administrador

### Puertos
- **Desarrollo**: 8080
- **Producción**: 8080 (configurable)

## 🔐 Seguridad

- Usuario por defecto: `admin`
- Contraseña por defecto: `admin123`
- Roles: `ADMIN`

## 📊 Logging

- **Desarrollo**: DEBUG level para todas las operaciones
- **Producción**: INFO level para operaciones críticas

## 🧪 Testing

```bash
# Ejecutar todos los tests
mvn test

# Ejecutar tests con cobertura
mvn test jacoco:report
```

## 📝 API Endpoints

La aplicación estará disponible en:
- **Base URL**: http://localhost:8080
- **Health Check**: http://localhost:8080/actuator/health
- **Swagger UI**: http://localhost:8080/swagger-ui.html (si está habilitado)

## 🐛 Troubleshooting

### Error: JAVA_HOME not defined
```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-21.0.2"
```

### Error: Database connection
Verificar que PostgreSQL esté ejecutándose y las credenciales sean correctas.

### Error: Port already in use
Cambiar el puerto en `application.properties`:
```properties
server.port=8081
```

## 📞 Soporte

Para problemas o preguntas, contactar al equipo de desarrollo.
