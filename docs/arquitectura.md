# Arquitectura del Sistema EducaRed

El sistema EducaRed utiliza una arquitectura moderna orientada a servicios,
diseñada para mejorar la escalabilidad, disponibilidad y mantenibilidad del portal universitario.

## Componentes principales
- **Frontend Web**: Aplicación web accesible desde navegadores.
- **Backend**: API REST desarrollada en Laravel.
- **Base de datos**: MySQL para almacenamiento persistente.
- **Cache**: Redis para mejorar el rendimiento.
- **Balanceador**: Nginx para distribuir tráfico.
- **CDN y Seguridad**: Cloudflare para protección DDoS y optimización.

## Flujo general
El usuario accede al sistema mediante el navegador, la solicitud pasa por Cloudflare,
luego Nginx la dirige al backend, el cual consulta Redis o MySQL según sea necesario.
