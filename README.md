# AnimeAnywhere

Plataforma de anime desarrollada con Java y Spring Boot, diseñada con una arquitectura modular y preparada para evolucionar hacia una arquitectura de microservicios.

## Tecnologías

- **Java 25**
- **Spring Boot 4.2.0**
- **Maven** — gestión del proyecto multi-módulo
- **Spring Data JPA** — persistencia de datos
- **Spring Security** — seguridad y autenticación
- **Spring Authorization Server** — servidor de autorización OAuth 2.0
- **Flyway** — gestión de migraciones de base de datos
- **PostgreSQL 18**
- **Docker Compose** — ejecución de servicios de infraestructura

## Estructura del proyecto

```text
AnimeAnywhere/
├── .github
│   └── workflows
│       └── ci.yml
├── scripts
│   └── dev.sh                  # ejecuta todos los servicios
├── services/
│   └── auth/                   # Servicio de autenticación
│       ├── src/
│       │   ├── main/
│       │   │   └── resources/
│       │   │       ├── application.yml
│       │   │       ├── application-dev.yml
│       │   │       └── application-prod.yml
│       │   └── test/
│       └── pom.xml
├── compose.yml                 # Servicios de infraestructura
├── compose.ci.yml              # Configuración aislada para CI
├── pom.xml                     # POM raíz
├── mvnw                        # Maven Wrapper
├── mvnw.cmd
├── .env                        # Variables locales (no versionar)
└── README.md
```

## Requisitos

Antes de ejecutar el proyecto, asegúrate de tener instalado:

- JDK 25.
- Docker.
- Docker Compose v2.
- Git.

No es necesario instalar Maven manualmente, ya que el proyecto incluye Maven Wrapper.

## Configuración del entorno

Crea un archivo `.env` en la raíz del proyecto:

```dotenv
# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=db_name
DB_USERNAME=db_user_name
DB_PASSWORD=db_user_password

# Auth service
AUTH_PORT=8080

# JPA
JPA_SHOW_SQL=true
JPA_DDL_AUTO=validate
```

## Base de datos

El proyecto utiliza PostgreSQL como sistema de gestión de base de datos y Docker Compose para ejecutarlo localmente.

Inicia PostgreSQL desde la raíz del proyecto:

```bash
docker compose up -d postgres
```

Comprueba el estado del contenedor:

```bash
docker compose ps
```

Para consultar los logs:

```bash
docker compose logs -f postgres
```

Para detener los servicios:

```bash
docker compose down
```

**Nota:** Los datos de PostgreSQL se almacenan en `./data/postgres`, por lo que detener el contenedor no elimina la información persistida.

## Ejecutar el servicio de autenticación

El servicio utiliza perfiles de Spring Boot para separar la configuración de desarrollo y producción.

### Desarrollo

Ejecuta el servicio desde la raíz del proyecto:

```bash
./mvnw spring-boot:run -pl services/auth -Dspring-boot.run.profiles=dev
```

En Windows:

```powershell
.\mvnw.cmd spring-boot:run -pl services/auth -Dspring-boot.run.profiles=dev
```

El perfil `dev` permite cargar las variables locales del archivo `.env` y habilitar configuraciones útiles durante el desarrollo.

Tambien puedes ejecutar todos los servicios con:

- Dando permiso de ejecucion una vez:
```bash
chmod +x ./scripts/dev.sh
```

- Ejecutando dev.sh
```bash
./scripts/dev.sh
```

### Producción

La configuración de producción se activa mediante el perfil `prod`:

```bash
SPRING_PROFILES_ACTIVE=prod java -jar ruta/al/archivo.jar
```

En producción, las credenciales y demás valores sensibles deben proporcionarse mediante variables de entorno o un gestor de secretos. No deben almacenarse en el repositorio.

## Construcción y pruebas

Ejecuta las pruebas y construye los módulos del proyecto:

```bash
./mvnw clean verify
```

Para Windows:

```powershell
.\mvnw.cmd clean verify
```

Para compilar sin ejecutar las pruebas:

```bash
./mvnw clean package -DskipTests
```

## Integración continua (CI)

El proyecto utiliza GitHub Actions para automatizar la validación del código.

El flujo de CI está diseñado para:

1. Obtener el código del repositorio.
2. Configurar Java 25.
3. Iniciar PostgreSQL mediante Docker Compose.
4. Ejecutar la construcción y las pruebas con Maven.
5. Mostrar los logs de PostgreSQL cuando ocurre un fallo.
6. Detener los contenedores y limpiar los recursos temporales.

Las credenciales y variables utilizadas por el workflow deben configurarse en **GitHub → Settings → Secrets and variables → Actions**.

## Configuración de Spring Boot

La configuración se divide por perfiles:

| Archivo | Propósito |
|---|---|
| `application.yml` | Configuración común |
| `application-dev.yml` | Configuración local de desarrollo |
| `application-prod.yml` | Configuración específica de producción, cuando sea necesaria |

Las propiedades de configuración pueden sobrescribirse mediante variables de entorno, lo que permite mantener las credenciales fuera del código fuente.

## Convenciones

- Mantener las credenciales fuera del repositorio.
- Utilizar migraciones Flyway para gestionar cambios en el esquema de base de datos.
- Evitar utilizar `ddl-auto: update` en producción.
- Mantener las configuraciones específicas de cada entorno en sus respectivos perfiles.
- Ejecutar `clean verify` antes de integrar cambios.
- Mantener los servicios y módulos desacoplados.

## Estado del proyecto

El proyecto se encuentra en desarrollo.

### Módulos

- [x] Configuración inicial del proyecto multi-módulo Maven.
- [x] Configuración de PostgreSQL mediante Docker Compose.
- [x] Configuración inicial del servicio de autenticación.
- [x] Configuración de perfiles de Spring Boot.
- [ ] Integración de Spring Security y Spring Authorization Server.
- [ ] Implementación completa del flujo de autenticación.
- [ ] Incorporación de nuevos servicios.
- [ ] Configuración del despliegue continuo (CD).

## Licencia

Este proyecto todavía no tiene una licencia definida.