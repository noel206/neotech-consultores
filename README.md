# neotech-consultores# NexoTech Consultores

<img width="320" height="100" alt="logo" src="https://github.com/user-attachments/assets/91c283c9-7aad-4422-b695-54a967a38ba3" />
<svg xmlns="http://www.w3.org/2000/svg" width="320" height="100" viewBox="0 0 320 100">
  <rect width="320" height="100" rx="14" fill="#0f2a44"/>
  <g stroke="#38bdf8" stroke-width="3" fill="none">
    <line x1="30" y1="50" x2="55" y2="28"/>
    <line x1="30" y1="50" x2="55" y2="72"/>
    <line x1="55" y1="28" x2="80" y2="50"/>
    <line x1="55" y1="72" x2="80" y2="50"/>
    <line x1="55" y1="28" x2="55" y2="72"/>
  </g>
  <g fill="#38bdf8">
    <circle cx="30" cy="50" r="7"/>
    <circle cx="55" cy="28" r="7"/>
    <circle cx="55" cy="72" r="7"/>
    <circle cx="80" cy="50" r="7"/>
</svg>



## 1. Presentación de la consultora

**NexoTech Consultores** es una consultoría informática que ayuda a pequeñas y medianas empresas a *diseñar, proteger y mantener* su infraestructura tecnológica. Analizamos las necesidades de cada cliente y le proponemos soluciones prácticas, seguras y adaptadas a su presupuesto.

**Integrantes:**

- **Noel Hidalgo Ortí**
- **Javier Montesa Bono**

> **Lema:** *"Conectamos tu negocio con la tecnología."*

## 2. ¿Qué hacemos?

Nuestra consultora ofrece los siguientes servicios:

- **Administración de sistemas:** instalación y gestión de servidores Windows y Linux.
- **Diseño y configuración de redes:** cableado, switches, routers, Wi-Fi y VLAN.
- **Seguridad informática:** cortafuegos, antivirus, control de accesos y auditorías.
- **Desarrollo de aplicaciones web:** páginas corporativas y tiendas online.
- **Copias de seguridad:** planes de backup automáticos, locales y en la nube.
- **Mantenimiento informático:** soporte técnico, actualizaciones y reparación de equipos.

## 3. Clientes con los que trabajamos

| Cliente | Sector | Necesidad tecnológica |
|---|---|---|
| TRIADA SPORT | Distribución deportiva | Infraestructura y servicios |
| HOTEL LEVANTE | Hostelería | Red y seguridad |
| EDUCA 21 | Educación | Usuarios y recursos |
| TECNOFÁBRICA | Industria | Redes y seguridad |
| COMERZIA | Comercio online | Aplicación web |

## 4. Elementos técnicos

Datos de nuestro servidor principal:

```
Servidor: srv-nexotech
IP: 192.168.1.10
Red: 192.168.1.0/24
Puerta de enlace: 192.168.1.1
```

Para comprobar la conexión con el servidor usamos el comando `ping 192.168.1.10`.

La configuración de red en Linux se guarda en el archivo `/etc/netplan/01-netcfg.yaml`:

```yaml
network:
  version: 2
  ethernets:
    eth0:
      addresses: [192.168.1.10/24]
      gateway4: 192.168.1.1
```

## 5. Enlaces de interés

- [Documentación de Linux (Ubuntu)](https://help.ubuntu.com/)
- [Documentación de Microsoft](https://learn.microsoft.com/es-es/)
- [Documentación de MDN](https://developer.mozilla.org/es/)
- [Documentación de Python](https://docs.python.org/es/3/)
- [Documentación de Wireshark](https://www.wireshark.org/docs/)

## 6. Imagen o logotipo

![Logotipo de NexoTech Consultores](logo.svg)
