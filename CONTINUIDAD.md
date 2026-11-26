# GUÍA DE CONTINUIDAD DEL PROYECTO

## 1. Identificación

- Proyecto: Misión Espacial 8.
- Fecha de inicio: 26/11/2026.
- Repositorio: https://github.com/yohadiaz17/mision-espacial-8
- Aplicación: https://yohadiaz17.github.io/mision-espacial-8/
- Rama principal: main.
- Archivo principal: index.html.
- Tecnologías: HTML, CSS, JavaScript, Supabase y GitHub Pages.
- Presupuesto: US$0.
- Desarrollo asistido por ChatGPT sin utilizar Work.

## 2. Objetivo

Desarrollar una aplicación web familiar interactiva, optimizada para teléfonos móviles, con almacenamiento persistente y sincronización entre dos usuarios autorizados.

## 3. Especificaciones visuales

- Temática espacial infantil.
- Diseño moderno, atractivo y alegre.
- Fondo azul espacial.
- Colores vivos, brillantes y contrastantes.
- Planetas ilustrados, estrellas, cohetes, meteoritos y elementos espaciales.
- Evitar diseños planos, apagados o excesivamente simples.
- Tarjetas visualmente atractivas para las actividades y restaurantes.
- Fotografía familiar original, sin alterar los rostros.
- Diseño adaptable a iPhone.
- Controles táctiles cómodos y legibles.

## 4. Funcionalidades requeridas

- Inicio de sesión privado.
- Dos cuentas de acceso independientes.
- Itinerario del sábado y domingo.
- Horarios de las actividades.
- Casillas de verificación interactivas.
- Restaurantes por descubrir.
- Restaurantes conocidos.
- Comidas recomendadas y horarios de cierre.
- Enlaces a Google Maps.
- Barra de progreso.
- Cuenta regresiva.
- Registro de gastos compartidos.
- Totalización de gastos en pesos dominicanos.
- Bitácora de notas compartidas.
- Guardado automático.
- Sincronización entre dispositivos.
- Recuperación de información al cerrar y abrir la aplicación.
- Acceso desde la pantalla de inicio del iPhone.
- Funcionamiento sin conexión y sincronización posterior, pendiente de implementar.

## 5. Arquitectura

GitHub Pages aloja la interfaz web.

Supabase administra la autenticación, la base de datos y la sincronización.

La información familiar no debe almacenarse en el repositorio público.

La fotografía familiar se almacena localmente en cada dispositivo en la versión propuesta actualmente.

## 6. Base de datos

Tablas creadas:

- mission_members: usuarios autorizados.
- mission_checks: actividades y restaurantes completados.
- mission_expenses: gastos compartidos.
- mission_notes: notas compartidas.
- mission_config: configuración e itinerario privado.

Se ejecutó correctamente el SQL de creación de tablas, permisos, políticas RLS y configuración de Realtime.

Se ejecutó correctamente el SQL de carga de la planificación, con 18 actividades y 13 restaurantes.

La efectividad de las políticas de seguridad todavía debe verificarse mediante pruebas.

## 7. Estado al 26/11/2026

### Confirmado

- Repositorio creado.
- Proyecto Supabase creado en el plan gratuito.
- Dos usuarios creados.
- SQL de creación de tablas ejecutado correctamente.
- SQL de carga de la planificación ejecutado correctamente.
- Archivo index.html existente en GitHub.
- GitHub Pages configurado desde main y root.
- Primer proceso pages build and deployment iniciado.

### Pendiente de verificar

- Que index.html contenga la última versión conectada a Supabase.
- Finalización exitosa de GitHub Pages.
- Acceso mediante ambas cuentas.
- Desactivación de registros públicos.
- Restricción efectiva de acceso a usuarios no autorizados.
- Persistencia de checks.
- Sincronización entre ambos teléfonos.
- Persistencia de gastos y notas.
- Comportamiento en Safari.
- Instalación desde la pantalla de inicio.

### Pendiente de desarrollar o mejorar

- Diseño espacial artístico definitivo.
- Ilustraciones espaciales de alta calidad.
- Presentación visual de itinerarios y restaurantes.
- Verificar la planificación contra el documento original.
- Completar los datos faltantes de restaurantes conocidos.
- Funcionamiento sin conexión.
- Cola persistente de cambios pendientes.
- Prevención de conflictos de sincronización.
- Exportación y respaldo de información.
- Documentación técnica complementaria.

## 8. Incidencias registradas

- Error 404 al intentar abrir GitHub Pages durante la primera publicación.
- GitHub Actions mostró el proceso de publicación en estado In progress.
- No se ha confirmado todavía la resolución del error 404.
- La versión HTML inicial utilizaba almacenamiento local y no permitía sincronización entre teléfonos.
- Se proporcionó una versión posterior conectada a Supabase, cuya publicación debe verificarse.

## 9. Punto exacto de continuación

1. Revisar el estado de GitHub Actions.
2. Confirmar que la publicación finalizó correctamente.
3. Abrir la aplicación publicada.
4. Verificar que aparezca el inicio de sesión.
5. Probar el acceso con las dos cuentas autorizadas.
6. Marcar una actividad desde un dispositivo.
7. Verificar su aparición en el segundo dispositivo.
8. Cerrar y abrir ambos navegadores para comprobar persistencia.
9. Verificar las restricciones de seguridad.
10. Continuar con las mejoras visuales y el funcionamiento sin conexión.

No reconstruir el proyecto desde cero.

## 10. REGLA OBLIGATORIA DE CONTINUIDAD

El desarrollo no debe depender de la memoria ni del historial de una conversación de inteligencia artificial.

Después de cada modificación significativa:

- Guardar los cambios en el código fuente.
- Actualizar esta guía de continuidad.
- Actualizar CHANGELOG.md.
- Actualizar DATABASE.sql cuando corresponda.
- Actualizar PRUEBAS.md.
- Identificar los archivos modificados.
- Registrar errores corregidos y pendientes.
- Registrar pruebas ejecutadas y resultados reales.
- Crear un commit descriptivo en GitHub.
- Documentar el punto exacto de continuación.
- Evitar regresiones.
- Conservar las funcionalidades existentes.
- No eliminar datos sin autorización.
- No publicar información privada ni credenciales secretas.

No esperar a que se agote el límite de una conversación para documentar los avances.

No declarar completada ninguna funcionalidad sin haberla verificado.

## 11. Instrucciones para cualquier nuevo agente de IA

Antes de trabajar, revisar el código fuente y los documentos de continuidad.

Continuar desde el último estado documentado.

Respetar las especificaciones funcionales y visuales.

No sustituir tecnologías ni contratar servicios adicionales sin autorización.

Mantener la seguridad y privacidad familiar.

Documentar cada modificación y sus pruebas.

## 12. Seguridad

Nunca incorporar al repositorio público:

- Contraseñas.
- Secret keys de Supabase.
- Claves service_role.
- Identificadores privados de usuarios.
- Correos electrónicos personales.
- Fotografías familiares.
- Itinerarios privados.
- Información personal de menores.

La clave publishable de Supabase puede utilizarse en la interfaz pública, siempre que los permisos y las políticas RLS estén correctamente configurados.

## 13. Documentos complementarios

- README.md
- CONTINUIDAD.md
- CHANGELOG.md
- DATABASE.sql
- PRUEBAS.md

Mantener estos documentos actualizados durante todo el desarrollo.
