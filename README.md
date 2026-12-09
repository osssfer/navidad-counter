# Cuenta regresiva para Navidad

Página estática adaptable a móviles, servida por Nginx en Docker.

## Despliegue en Coolify

1. Sube esta carpeta a un repositorio Git (GitHub, GitLab o Gitea).
2. En Coolify, crea un recurso **New Resource → Public Repository** (o Private Repository).
3. Selecciona el repositorio y la rama.
4. En Build Pack selecciona **Dockerfile**.
5. Dockerfile Location: `/Dockerfile`.
6. Puerto del contenedor: `80`.
7. En Domains agrega tu dominio, por ejemplo `https://navidad.tudominio.cl`.
8. Guarda y pulsa **Deploy**.

No requiere variables de entorno, base de datos ni volúmenes.

## Desarrollo local

```bash
docker build -t navidad-countdown .
docker run --rm -p 8080:80 navidad-countdown
```

Abre http://localhost:8080
