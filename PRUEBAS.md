# CONTROL DE CALIDAD Y PRUEBAS

Proyecto: Misión Espacial 8.
Versión: 0.1.0.
Fecha: 26/11/2026.

## 1. Objetivo

Garantizar el funcionamiento, la seguridad, la persistencia de datos y la sincronización entre dispositivos, evitando regresiones durante el desarrollo.

## 2. Resultados confirmados

| Prueba | Resultado |
|---|---|
| Creación del repositorio GitHub | Correcto |
| Creación del proyecto Supabase | Correcto |
| Estado de Supabase | Healthy |
| Creación de dos usuarios | Correcto |
| Ejecución del SQL de estructura | Correcto |
| Ejecución del SQL del itinerario | Correcto |
| Existencia de index.html | Confirmado |
| Configuración de GitHub Pages | Correcto |
| Publicación inicial | En proceso al momento de la última comprobación |

## 3. Pruebas funcionales pendientes

- [ ] Confirmar publicación exitosa.
- [ ] Verificar que se publique la última versión de index.html.
- [ ] Iniciar sesión con la primera cuenta.
- [ ] Iniciar sesión con la segunda cuenta.
- [ ] Verificar las 18 actividades.
- [ ] Verificar los 13 restaurantes.
- [ ] Comparar la información con el documento original.
- [ ] Marcar una actividad.
- [ ] Desmarcar una actividad.
- [ ] Marcar un restaurante visitado.
- [ ] Desmarcar un restaurante.
- [ ] Verificar la barra de progreso.
- [ ] Verificar la cuenta regresiva.
- [ ] Comprobar los enlaces de Google Maps.
- [ ] Registrar un gasto.
- [ ] Eliminar un gasto.
- [ ] Verificar la totalización de gastos.
- [ ] Registrar una nota.
- [ ] Eliminar una nota.
- [ ] Cargar la fotografía familiar.
- [ ] Cerrar sesión correctamente.

## 4. Pruebas de sincronización y persistencia

- [ ] Marcar una actividad desde el dispositivo A.
- [ ] Confirmar que aparezca marcada en el dispositivo B.
- [ ] Desmarcarla desde el dispositivo B.
- [ ] Confirmar el cambio en el dispositivo A.
- [ ] Marcar actividades diferentes simultáneamente.
- [ ] Verificar que no se pierda ninguno de los cambios.
- [ ] Registrar gastos desde ambos dispositivos.
- [ ] Verificar que ambos visualicen el mismo total.
- [ ] Registrar notas desde ambos dispositivos.
- [ ] Cerrar y volver a abrir la aplicación.
- [ ] Verificar que todos los datos permanezcan guardados.
- [ ] Comprobar recuperación después de perder la conexión.
- [ ] Comprobar sincronización de cambios realizados sin conexión cuando esta función sea implementada.

## 5. Pruebas de seguridad

- [ ] Confirmar que los registros públicos estén desactivados.
- [ ] Verificar que una contraseña incorrecta impida el acceso.
- [ ] Verificar que un visitante sin sesión no pueda consultar los datos.
- [ ] Verificar que un usuario no autorizado no pueda consultar ni modificar los datos.
- [ ] Comprobar que RLS esté habilitado en todas las tablas.
- [ ] Comprobar los permisos de lectura, escritura y eliminación.
- [ ] Verificar que no existan credenciales secretas en GitHub.
- [ ] Verificar que la información familiar no esté expuesta públicamente.
- [ ] Verificar que la fotografía no esté publicada en el repositorio.
- [ ] Comprobar que cerrar sesión impida seguir consultando los datos privados.

## 6. Pruebas de diseño y compatibilidad

- [ ] Visualización correcta en Safari para iPhone.
- [ ] Visualización correcta en Chrome.
- [ ] Visualización correcta en computadora.
- [ ] Instalación en la pantalla de inicio del iPhone.
- [ ] Tamaño adecuado de los textos.
- [ ] Controles táctiles cómodos.
- [ ] Ausencia de desplazamiento horizontal.
- [ ] Colores vivos y contrastantes.
- [ ] Ilustraciones espaciales de calidad.
- [ ] Tarjetas de actividades atractivas.
- [ ] Tarjetas de restaurantes atractivas.
- [ ] Fotografía familiar sin deformaciones.
- [ ] Navegación intuitiva.
- [ ] Diseño aprobado por la propietaria.

## 7. Incidencias conocidas

### INC-001 — Error 404

Descripción: GitHub Pages mostró un error 404 durante la primera publicación.

Causa probable: publicación todavía en proceso.

Evidencia: GitHub Actions mostró pages build and deployment en estado In progress.

Estado: pendiente de verificar resolución.

### INC-002 — Almacenamiento exclusivamente local

Descripción: la primera versión HTML no permitía compartir los cambios entre dispositivos.

Solución propuesta: integración con Supabase.

Estado: pendiente de verificar la versión publicada y ejecutar pruebas reales.

### INC-003 — Funcionamiento sin conexión

Descripción: la versión propuesta necesita Internet para guardar cambios en Supabase.

Solución pendiente: almacenamiento local persistente, cola de operaciones y sincronización posterior.

Estado: pendiente de desarrollo.

### INC-004 — Diseño espacial preliminar

Descripción: la interfaz propuesta todavía no incorpora todas las ilustraciones artísticas solicitadas.

Estado: pendiente de mejora y aprobación.

### INC-005 — Identificadores dependientes del orden

Descripción: los checks utilizan identificadores basados en la posición de las actividades y restaurantes.

Riesgo: modificar el orden podría asociar checks existentes con elementos incorrectos.

Solución pendiente: utilizar identificadores permanentes y migrar los datos existentes de forma segura.

### INC-006 — Posibles conflictos de sincronización

Descripción: las actualizaciones simultáneas y las consultas periódicas podrían provocar inconsistencias temporales.

Estado: pendiente de pruebas y corrección si corresponde.

## 8. Formato para registrar nuevas pruebas

- Fecha:
- Versión:
- Commit:
- Funcionalidad:
- Dispositivo:
- Navegador:
- Procedimiento:
- Resultado esperado:
- Resultado obtenido:
- Estado: aprobado, fallido o pendiente.
- Evidencia:
- Corrección aplicada:
- Prueba posterior:

## 9. Prevención de regresiones

Después de cada modificación significativa, repetir las pruebas relacionadas con:

- Inicio de sesión.
- Seguridad.
- Carga del itinerario.
- Checks.
- Sincronización.
- Persistencia.
- Gastos.
- Notas.
- Navegación.
- Compatibilidad móvil.

No declarar una funcionalidad como aprobada sin ejecutar la prueba correspondiente.

No eliminar datos reales durante las pruebas.

Utilizar registros de prueba identificables y eliminarlos al finalizar cuando corresponda.

## 10. Regla de continuidad

Actualizar este archivo después de cada sesión de pruebas.

Registrar resultados reales, incluyendo errores y limitaciones.

No depender del historial de conversaciones para recuperar información técnica.

No publicar datos familiares, contraseñas ni información privada en las evidencias.
