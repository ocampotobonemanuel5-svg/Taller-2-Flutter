# UserMaster App — Taller 2 Flutter: Clean Architecture

Este proyecto es la solución al **Taller 2 de Flutter**, enfocado en la construcción de una aplicación de autenticación base implementando **Clean Architecture (Arquitectura Limpia)**.

## Características de la Aplicación

1. **Splash Screen**: Pantalla de presentación inicial que muestra el texto "FLUTTER" centrado y redirige automáticamente al Login tras 2.5 segundos.
2. **Inicio de Sesión (Login)**: Formulario con validación de campos de email y contraseña.
3. **Registro (Register)**: Formulario con campos de nombre, email, contraseña y confirmación de contraseña, incluyendo validaciones personalizadas.
4. **Recuperación de Contraseña (Forgot Password)**: Formulario con campo de email y simulación de envío de correo de restablecimiento.
5. **Panel de Inicio (Home)**: Una pantalla de bienvenida para los usuarios que hayan iniciado sesión correctamente, con la opción de cerrar sesión.

---

## Arquitectura del Proyecto

El proyecto está estructurado siguiendo estrictamente **Clean Architecture**, dividiéndose en capas:

* **Core (`lib/core/`)**: Contiene constantes de diseño, clases de manejo de errores globales (failures y exceptions), temas visuales de la aplicación, utilidades de validación y widgets compartidos.
* **Features (`lib/features/`)**:
  * **Splash**: Capa de presentación para el flujo inicial.
  * **Auth**:
    * **Domain**: Contiene las entidades (`User`), interfaces de repositorios y los casos de uso (`LoginUseCase`, `RegisterUseCase`, `RecoverPasswordUseCase`). *Esta capa es independiente de dependencias externas.*
    * **Data**: Modelos de datos (`UserModel`), fuentes de datos locales simuladas en memoria (`AuthLocalDataSource`) e implementaciones de los repositorios (`AuthRepositoryImpl`).
    * **Presentation**: Manejador de estado (`AuthCubit` y `AuthState`), pantallas (`pages/`) y widgets del formulario.

### Manejo de Estado e Inyección de Dependencias
* **Manejo de Estado**: Se utiliza `flutter_bloc` mediante **Cubit** para mantener una arquitectura reactiva y limpia.
* **Inyección de Dependencias**: Se gestiona mediante `get_it` en el archivo `lib/injection_container.dart`.
* **Programación Funcional**: El flujo de errores se gestiona utilizando el patrón `Either` proveído por la librería `dartz`.
* **Enrutamiento**: Se implementa `go_router` para configurar las rutas de forma declarativa.

---

## Simulación de Datos (En Memoria)

Para cumplir con los requerimientos del taller sin necesitar un backend real o Firebase, se ha desarrollado un origen de datos simulado (`AuthLocalDataSourceImpl` en `lib/features/auth/data/datasources/auth_local_datasource.dart`).
* **Usuario por Defecto**: Puedes iniciar sesión directamente usando:
  * **Email**: `admin@usermaster.com`
  * **Contraseña**: `password123`
* **Persistencia en la Sesión**: Cuando te registras con un nuevo usuario desde la pantalla de Registro, este se añade a la lista en memoria. Podrás iniciar sesión inmediatamente con los datos registrados mientras no cierres o reinicies por completo la aplicación en tu simulador.

---

## Instrucciones para Ejecutar el Proyecto Localmente

Sigue estos pasos para correr la aplicación en tu entorno de desarrollo local:

### Prerrequisitos
- Tener instalado el SDK de Flutter (versión `>=3.12.2`).
- Tener configurado un simulador (Android/iOS) o dispositivo físico conectado.

### Configuración e Inicio

1. **Obtener dependencias**:
   Ejecuta el siguiente comando en la raíz del proyecto para descargar e instalar los paquetes configurados (`flutter_bloc`, `get_it`, `dartz`, `go_router`, `equatable`):
   ```bash
   flutter pub get
   ```

2. **Ejecutar la Aplicación**:
   Corre el proyecto usando el comando estándar de Flutter:
   ```bash
   flutter run
   ```

3. **Ejecutar en un dispositivo específico (opcional)**:
   Si tienes múltiples dispositivos conectados, puedes listarlos y seleccionar uno:
   ```bash
   flutter devices
   flutter run -d <nombre-del-dispositivo>
   ```
