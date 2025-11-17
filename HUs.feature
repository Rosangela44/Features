Feature: HU01 - Reportar puntos críticos
  Como ciudadano
  Quiero tomar una foto y registrar la ubicación de un punto crítico de basura
  Para que las autoridades puedan atenderlo.

Scenario: E1 - El usuario toma una foto y confirma ubicación
  Given que el usuario está en "Reportar punto crítico"
  When toma una foto del lugar
  And el sistema detecta la ubicación mediante GPS
  Then se muestra la vista previa con foto y ubicación detectada

  Examples: INPUT
    | acción | dato |
    | tomar foto | imagen.jpg |
    | GPS | coordenadas detectadas |

  Examples: OUTPUT
    | vista previa | ubicación |
    | foto cargada | GPS detectado |

Scenario: E2 - Error de ubicación
  Given que el usuario intenta enviar el reporte
  When el GPS no detecta coordenadas válidas
  Then se muestra un mensaje solicitando activar la ubicación

  Examples: INPUT
    | GPS | estado |
    | sin señal | sin coordenadas |

  Examples: OUTPUT
    | mensaje |
    | "Active su ubicación para continuar" |

Scenario: E3 - Envío exitoso del reporte
  Given que la foto y ubicación ya fueron confirmadas
  When el usuario hace clic en “Enviar reporte”
  Then el sistema guarda el reporte
  And muestra “Reporte enviado exitosamente”

  Examples: INPUT
    | foto | ubicación | acción |
    | imagen.jpg | coordenadas | enviar |

  Examples: OUTPUT
    | mensaje | estado |
    | "Reporte enviado exitosamente" | guardado |

Feature: HU02 - Visualizar reportes en el mapa
  Como usuario
  Quiero ver los reportes realizados en mi distrito
  Para identificar las zonas más afectadas.

Scenario: E1 - Visualización general del mapa
  Given que el usuario accede a la sección "Mapa"
  When el sistema carga los reportes disponibles
  Then se muestran los puntos con sus estados (Crítico, En proceso, Resuelto)

  Examples: INPUT
    | acción |
    | abrir mapa |

  Examples: OUTPUT
    | elementos mostrados |
    | marcadores con estados |

Scenario: E2 - Vista filtrada por distrito
  Given que el usuario desea ver reportes de su zona
  When selecciona su distrito
  Then el sistema muestra solo los reportes de ese distrito

  Examples: INPUT
    | acción | distrito |
    | filtrar | distrito seleccionado |

  Examples: OUTPUT
    | reportes mostrados |
    | solo reportes del distrito |

Feature: HU03 - Consultar estado del reporte
  Como ciudadano
  Quiero consultar el estado de mi reporte
  Para saber si ha sido atendido.

Scenario: E1 - Consulta exitosa del reporte
  Given que el usuario accede a “Mis reportes”
  When selecciona un reporte
  Then el sistema muestra su estado actual

  Examples: INPUT
    | acción | reporte |
    | seleccionar | ID_reporte |

  Examples: OUTPUT
    | estado mostrado |
    | Crítico / En proceso / Resuelto |

Scenario: E2 - Reporte sin actualizaciones
  Given que el usuario revisa un reporte sin seguimiento
  When no existen registros de acciones
  Then se muestra “Sin actualizaciones registradas”

  Examples: INPUT
    | reporte | acciones |
    | ID_reporte | ninguna |

  Examples: OUTPUT
    | mensaje |
    | "Sin actualizaciones registradas" |

Feature: HU04 - Filtrar reportes
  Como usuario
  Quiero filtrar los reportes por distrito o estado
  Para encontrar información relevante.

Scenario: E1 - Filtro aplicado correctamente
  Given que el usuario quiere reportes específicos
  When selecciona un distrito y un estado
  Then se muestran solo los reportes que coinciden

  Examples: INPUT
    | distrito | estado |
    | Miraflores | Crítico |

  Examples: OUTPUT
    | reportes mostrados |
    | solo Miraflores + Crítico |

Scenario: E2 - Sin coincidencias
  Given que el usuario aplica filtros poco comunes
  When no existen reportes coincidentes
  Then se muestra “No se encontraron resultados”

  Examples: INPUT
    | distrito | estado |
    | Pueblo Libre | Resuelto |

  Examples: OUTPUT
    | mensaje |
    | "No se encontraron resultados" |

Feature: HU05 - Notificación de avance
  Como usuario
  Quiero recibir notificaciones cuando mi reporte cambie de estado
  Para mantenerme informado.

Scenario: E1 - Notificación exitosa
  Given que el municipio cambia el estado del reporte
  When el sistema registra la actualización
  Then se envía una notificación al usuario

  Examples: INPUT
    | reporte | nuevo_estado |
    | ID_123 | En proceso |

  Examples: OUTPUT
    | notificación |
    | "Tu reporte ha cambiado a: En proceso" |

Scenario: E2 - Notificaciones desactivadas
  Given que el usuario tiene notificaciones apagadas
  When ocurre una actualización
  Then el sistema no envía alerta, solo registra en historial

  Examples: INPUT
    | notificaciones | cambio_estado |
    | desactivadas | sí |

  Examples: OUTPUT
    | acción del sistema |
    | registrar en historial |

Feature: HU06 - Ver acciones realizadas
  Como ciudadano
  Quiero ver las acciones realizadas por las autoridades
  Para verificar el seguimiento del reporte.

Scenario: E1 - Visualización de acciones completas
  Given que el usuario abre el detalle del reporte
  When existen acciones registradas
  Then se muestran fechas, descripciones y fotos del antes y después

  Examples: INPUT
    | reporte | acciones |
    | ID_456 | 3 acciones |

  Examples: OUTPUT
    | contenido mostrado |
    | acciones + fotos |

Scenario: E2 - Sin acciones realizadas
  Given que el usuario revisa un reporte nuevo
  When aún no hay acciones registradas
  Then el sistema muestra “Aún no se han realizado acciones”

  Examples: INPUT
    | reporte | acciones |
    | ID_789 | ninguna |

  Examples: OUTPUT
    | mensaje |
    | "Aún no se han realizado acciones" |


Feature: HU07 - Participar como voluntario
  Como usuario comprometido
  Quiero unirme a campañas de limpieza
  para contribuir a mejorar mi comunidad.

Scenario: E1 - Registro como voluntario
  Given que el usuario está en la sección "Voluntariado"
  When selecciona la opción "Participar"
  Then el sistema registra su participación
  And muestra un mensaje con los detalles del evento

Examples: INPUT
  | Nombre     | Evento                |
  | Ana Gómez  | Limpieza Costanera    |
Examples: OUTPUT
  | Confirmación        |
  | Registro completado  |

---

Feature: HU08 - Compartir en redes sociales
  Como usuario digital
  Quiero compartir reportes o resultados en redes sociales
  para fomentar la conciencia ambiental.

Scenario: E1 - Compartir un reporte
  Given que el usuario visualiza un reporte
  When selecciona "Compartir" y elige una red social
  Then el sistema genera la publicación con imagen, descripción y enlace

Examples: INPUT
  | Red       | ReporteID |
  | Facebook  | REP-202   |
Examples: OUTPUT
  | Acción                |
  | Vista previa generada |

---

Feature: HU09 - Adjuntar múltiples fotos
  Como ciudadano
  Quiero adjuntar varias fotos al reportar un punto crítico
  para dar mejor evidencia visual.

Scenario: E1 - Carga exitosa de fotos
  Given que el usuario selecciona varias fotos desde su galería
  When las adjunta al reporte
  Then el sistema muestra la vista previa de todas

Examples: INPUT
  | CantidadFotos |
  | 3             |
Examples: OUTPUT
  | Vista previa        |
  | 3 imágenes visibles |

Scenario: E2 - Error al cargar imágenes
  Given que el usuario adjunta imágenes corruptas o muy pesadas
  When el sistema detecta el error
  Then muestra un mensaje indicando que no se pudieron cargar

Examples: INPUT
  | TipoError |
  | Archivo corrupto |
Examples: OUTPUT
  | Mensaje                          |
  | "No se pudieron cargar las imágenes" |

---

Feature: HU10 - Agregar descripción detallada
  Como ciudadano
  Quiero escribir una descripción detallada del punto crítico
  para que el municipio comprenda mejor la situación.

Scenario: E1 - Descripción válida
  Given que el usuario redacta una descripción de hasta 500 caracteres
  When guarda o envía el reporte
  Then el sistema almacena la descripción correctamente

Examples: INPUT
  | Descripción                                           |
  | "Acumulación de basura desde hace una semana..."      |
Examples: OUTPUT
  | Resultado                        |
  | Descripción guardada correctamente |

Scenario: E2 - Descripción insuficiente
  Given que el usuario intenta enviar sin descripción
  When presiona "Enviar"
  Then el sistema muestra un mensaje indicando que la descripción es obligatoria

Examples: INPUT
  | Descripción |
  | (vacío)     |
Examples: OUTPUT
  | Mensaje                               |
  | "La descripción es obligatoria"       |

---

Feature: HU11 - Guardar reporte como borrador
  Como ciudadano
  Quiero guardar mi reporte como borrador
  para completarlo más tarde.

Scenario: E1 - Guardado exitoso del borrador
  Given que el usuario está creando un reporte
  When selecciona "Guardar como borrador"
  Then el sistema guarda el progreso y marca el reporte como "Borrador"

Examples: INPUT
  | Estado   |
  | Borrador |
Examples: OUTPUT
  | Acción                  |
  | Reporte guardado como borrador |

Scenario: E2 - Recuperación de borrador
  Given que el usuario tiene borradores guardados
  When accede a la lista de borradores y selecciona uno
  Then puede editar y continuar llenándolo

Examples: INPUT
  | ID_Borrador |
  | B-300       |
Examples: OUTPUT
  | Resultado                |
  | Reporte cargado para edición |

---

Feature: HU12 - Enviar reporte sin conexión
  Como ciudadano
  Quiero enviar mi reporte incluso sin conexión a internet
  para que se sincronice cuando haya señal.

Scenario: E1 - Envío sin conexión
  Given que el usuario no tiene conexión
  When presiona "Enviar reporte"
  Then el sistema guarda el reporte como "Pendiente de envío"
  And muestra mensaje indicando que se enviará cuando haya conexión

Examples: INPUT
  | Conexión |
  | Offline  |
Examples: OUTPUT
  | Estado                   |
  | Pendiente de envío       |

Scenario: E2 - Sincronización automática
  Given que existen reportes pendientes
  When el usuario recupera conexión
  Then el sistema sincroniza y envía los reportes pendientes

Examples: INPUT
  | Evento      |
  | Reconexión  |
Examples: OUTPUT
  | Resultado         |
  | Reportes enviados |

---

Feature: HU13 - Editar o eliminar mi reporte
  Como ciudadano
  Quiero editar o eliminar mis reportes
  para corregir información o eliminar datos incorrectos.

Scenario: E1 - Edición exitosa
  Given que el usuario selecciona "Editar" en un reporte propio
  When modifica campos permitidos y guarda
  Then el sistema actualiza el reporte y muestra confirmación

Examples: INPUT
  | CampoModificado | NuevoValor         |
  | Descripción     | "Actualizado..."   |
Examples: OUTPUT
  | Mensaje                      |
  | "Cambios guardados exitosamente" |

Scenario: E2 - Eliminación confirmada
  Given que el usuario solicita eliminar un reporte
  When confirma la eliminación en el diálogo
  Then el sistema borra el reporte y muestra confirmación

Examples: INPUT
  | ID_Reporte |
  | REP-450    |
Examples: OUTPUT
  | Mensaje                         |
  | "Reporte eliminado correctamente" |

---

Feature: HU14 - Confirmación de envío
  Como ciudadano
  Quiero recibir una confirmación visual y textual al enviar un reporte
  para estar seguro de que llegó al municipio.

Scenario: E1 - Envío exitoso
  Given que el usuario envía un reporte correctamente
  When el servidor confirma recepción
  Then el sistema muestra un mensaje y animación de confirmación
  And marca el reporte como "Enviado"

Examples: INPUT
  | Acción |
  | Enviar |
Examples: OUTPUT
  | Confirmación                 |
  | "Reporte enviado correctamente" |

Scenario: E2 - Error en el envío
  Given que ocurre una falla al enviar
  When el sistema detecta el error
  Then muestra un mensaje e invita a reintentar

Examples: INPUT
  | Error |
  | Timeout |
Examples: OUTPUT
  | Mensaje                       |
  | "Error al enviar, intente nuevamente" |

---

Feature: HU15 - Ver detalles del reporte
  Como ciudadano
  Quiero visualizar los detalles completos de un reporte
  para conocer su ubicación exacta, estado, fecha y fotografías.

Scenario: E1 - Visualización exitosa de detalles
  Given que el usuario selecciona un reporte desde el mapa o historial
  When el sistema carga los datos del reporte
  Then muestra ID, fecha, dirección, estado, descripción, fotos y comentarios

Examples: INPUT
  | ID_Reporte |
  | REP-512    |
Examples: OUTPUT
  | Campos mostrados                                            |
  | ID, Fecha, Dirección, Estado, Descripción, Fotos, Comentarios |

---

Feature: HU16 - Ver mapa de calor
  Como ciudadano
  Quiero visualizar un mapa de calor con las zonas de mayor concentración de reportes
  para identificar puntos críticos de contaminación.

Scenario: E1 - Visualización del mapa de calor
  Given que existen reportes en distintas zonas
  When el usuario selecciona "Ver mapa de calor"
  Then el sistema genera un gradiente de colores según densidad de reportes

Examples: INPUT
  | Acceso |
  | Mapas  |
Examples: OUTPUT
  | Visualización |
  | Mapa de calor renderizado |

---

Feature: HU17 - Ordenar reportes por fecha o prioridad
  Como ciudadano
  Quiero ordenar mis reportes por fecha o prioridad
  para ver los más recientes o los más urgentes.

Scenario: E1 - Ordenar por fecha descendente
  Given que el usuario selecciona "Ordenar por fecha - descendente"
  When el sistema aplica el ordenamiento
  Then muestra primero los reportes más recientes

Examples: INPUT
  | Ordenamiento |
  | Fecha_descendiente |
Examples: OUTPUT
  | Resultado |
  | Lista ordenada por fecha |

Scenario: E2 - Ordenar por prioridad
  Given que el usuario selecciona "Ordenar por prioridad"
  When el sistema aplica el orden
  Then muestra reportes agrupados por prioridad (Alta/Media/Baja)

Examples: INPUT
  | Ordenamiento |
  | Prioridad |
Examples: OUTPUT
  | Resultado |
  | Lista ordenada por prioridad |

---

Feature: HU18 - Validar reportes duplicados
  Como ciudadano
  Quiero que el sistema detecte si intento registrar un reporte duplicado
  para evitar duplicar información.

Scenario: E1 - Intento de crear un reporte existente
  Given que el usuario completa un reporte similar a uno existente
  When presiona "Crear reporte"
  Then el sistema detecta similitud y muestra el reporte existente en una ventana emergente

Examples: INPUT
  | Coordenadas | FotoSimiliar |
  | -12.05,-77.03 | sí |
Examples: OUTPUT
  | Mensaje |
  | "Ya existe un reporte similar" |

---

Feature: HU19 - Descargar historial de reportes
  Como ciudadano
  Quiero descargar el historial de mis reportes
  para mantener un registro personal.

Scenario: E1 - Descarga exitosa del historial
  Given que el usuario selecciona rango de fechas y formato (PDF)
  When solicita la descarga
  Then el sistema genera y descarga el archivo correctamente

Examples: INPUT
  | Rango       | Formato |
  | 2025-01-01/2025-06-30 | PDF |
Examples: OUTPUT
  | Archivo |
  | "historial_reportes.pdf descargado" |

---

Feature: HU20 - Calificar la atención municipal
  Como ciudadano
  Quiero calificar la atención de la aplicación o del municipio
  para que se tomen en cuenta mis opiniones.

Scenario: E1 - Calificar al finalizar un reporte
  Given que el reporte fue atendido
  When el usuario completa la calificación (ej. 4 estrellas) y comentario
  Then el sistema guarda la calificación y muestra agradecimiento

Examples: INPUT
  | Calificación | Comentario |
  | 4 estrellas   | "Buen servicio" |
Examples: OUTPUT
  | Resultado |
  | "Calificación registrada" |

Scenario: E2 - Acceso manual a la sección de calificación
  Given que el usuario accede a "Calificar atención municipal"
  When completa la calificación
  Then el sistema registra la opinión

Examples: INPUT
  | Calificación |
  | 5 estrellas |
Examples: OUTPUT
  | Mensaje |
  | "Gracias por tu opinión" |

---

Feature: HU21 - Alerta preventiva por condiciones ambientales críticas
  Como ciudadano
  Quiero recibir alertas preventivas ante condiciones ambientales críticas
  para proteger mi seguridad y la de mi familia.

Scenario: E1 - Recepción de la alerta preventiva
  Given que el sistema recibe datos de calidad ambiental de fuentes confiables
  When detecta condición crítica en la zona del usuario
  Then envía una notificación automática y muestra ventana emergente con detalles

Examples: INPUT
  | Fuente | Métrica |
  | Estación_Aire | PM2.5>150 |
Examples: OUTPUT
  | Notificación |
  | "Alerta preventiva: calidad del aire crítica" |

Scenario: E2 - Consulta de historial de alertas
  Given que el usuario abre la sección de alertas
  When solicita ver historial
  Then el sistema muestra alertas previas recibidas

Examples: INPUT
  | Usuario |
  | user_77 |
Examples: OUTPUT
  | Historial |
  | Lista de alertas previas |

---

Feature: HU22 - Recordatorio de campañas
  Como usuario
  Quiero recibir recordatorios sobre campañas de limpieza en mi zona
  para participar activamente y no perder las fechas.

Scenario: E1 - Recordatorio automático de campaña
  Given que el usuario tiene notificaciones activadas
  When se aproxima la fecha de una campaña en su distrito
  Then el sistema envía recordatorio con nombre, fecha, ubicación y enlace

Examples: INPUT
  | Campaña | Fecha        |
  | Limpieza Parque | 2025-12-25 |
Examples: OUTPUT
  | Notificación |
  | "Recordatorio: Limpieza Parque - 25/12/2025 - 09:00" |

Scenario: E2 - Recordatorio desactivado
  Given que el usuario desactiva recordatorios de campañas
  When se programa una nueva campaña
  Then el sistema no envía recordatorio al usuario

Examples: INPUT
  | Preferencia |
  | Desactivada |
Examples: OUTPUT
  | Resultado |
  | "Sin notificación" |

---

Feature: HU23 - Alertas por zonas cercanas
  Como ciudadano
  Quiero recibir alertas cuando se registren nuevos reportes cerca de mi ubicación
  para mantenerme informado sobre puntos críticos de mi zona.

Scenario: E1 - Recepción de alerta por reporte cercano
  Given que el usuario tiene alertas activadas y ubicación habilitada
  When se registra un reporte a menos de 1 km
  Then el sistema envía notificación con distancia y enlace al reporte

Examples: INPUT
  | Distancia |
  | 800 m     |
Examples: OUTPUT
  | Notificación |
  | "Nuevo punto crítico de basura a 800 m" |

Scenario: E2 - Configurar radio de alerta
  Given que el usuario ajusta radio de alerta a 500 m
  When se registra un reporte a 600 m
  Then el usuario no recibe notificación

Examples: INPUT
  | Radio |
  | 500 m |
Examples: OUTPUT
  | Resultado |
  | "No notificado" |

---

Feature: HU24 - Configurar tipo de notificaciones
  Como ciudadano
  Quiero configurar qué tipo de notificaciones recibir
  para mantenerme informado solo sobre lo que me interesa.

Scenario: E1 - Personalización de notificaciones
  Given que el usuario accede a configuración de notificaciones
  When desactiva tipos no deseados y guarda
  Then el sistema aplica y recuerda las preferencias incluso al cerrar sesión

Examples: INPUT
  | Activadas     |
  | Alertas cercanas |
Examples: OUTPUT
  | Preferencia |
  | "Guardada correctamente" |

---

Feature: HU25 - Notificación de verificación
  Como ciudadano
  Quiero recibir una notificación cuando las autoridades confirmen la atención de un reporte
  para saber que mi reporte fue validado.

Scenario: E1 - Recepción de notificación de verificación
  Given que la autoridad marca un reporte como "Verificado"
  When el sistema procesa la acción
  Then envía notificación con enlace al detalle del reporte

Examples: INPUT
  | ID_Reporte |
  | REP-58     |
Examples: OUTPUT
  | Notificación |
  | "Tu reporte #58 ha sido verificado. ¡Gracias!" |

---

Feature: HU26 - Alertas de nuevas iniciativas
  Como ciudadano
  Quiero recibir alertas sobre nuevas iniciativas ambientales
  para mantenerme informado y participar.

Scenario: E1 - Notificación de nueva iniciativa
  Given que se crea una nueva iniciativa
  When el usuario tiene activadas las alertas de iniciativas
  Then el sistema envía notificación con título, resumen y enlace

Examples: INPUT
  | Título                     |
  | "Reciclaje en tu distrito"  |
Examples: OUTPUT
  | Notificación |
  | "Nueva iniciativa: Reciclaje en tu distrito - Ver más" |

Scenario: E2 - Abrir iniciativa desde alerta
  Given que el usuario recibe la notificación
  When presiona la notificación
  Then la app abre la pantalla de detalle de la iniciativa

Examples: INPUT
  | Acción |
  | Pulsar notificación |
Examples: OUTPUT
  | Resultado |
  | "Detalle de iniciativa mostrado" |

---

Feature: HU27 - Mensajes de motivación
  Como usuario
  Quiero recibir mensajes motivacionales cuando participo o reporto
  para mantenerme activo en la comunidad EcoAlerta.

Scenario: E1 - Envío tras acción positiva
  Given que el usuario completa una acción positiva
  When el sistema registra la acción
  Then muestra un mensaje motivador en la pantalla principal

Examples: INPUT
  | Acción |
  | Reportar |
Examples: OUTPUT
  | Mensaje |
  | "¡Gracias! Tu aporte ayuda a mantener limpia la ciudad." |

Scenario: E2 - Prevención de mensajes repetidos
  Given que el usuario ya recibió un mensaje motivacional hoy
  When realiza otra acción positiva el mismo día
  Then el sistema no envía nuevo mensaje hasta el siguiente día

Examples: INPUT
  | Fecha |
  | Hoy |
Examples: OUTPUT
  | Resultado |
  | "No enviar mensaje adicional hoy" |

---

Feature: HU28 - Ver calendario de campañas
  Como ciudadano
  Quiero ver un calendario con las próximas campañas ambientales
  para participar continuamente en mi comunidad.

Scenario: E1 - Presentar calendario de campañas
  Given que el usuario pulsa "Calendario de campañas"
  When la sección se carga
  Then se muestra calendario con campañas (si existen)

Examples: INPUT
  | Acción |
  | Abrir calendario |
Examples: OUTPUT
  | Visualización |
  | "Calendario con campañas mostrado" |

Scenario: E2 - Ver campañas favoritas resaltadas
  Given que el usuario marcó campañas favoritas
  When abre calendario
  Then estas aparecen resaltadas

Examples: INPUT
  | Usuario |
  | user_130 |
Examples: OUTPUT
  | Resultado |
  | "Campañas favoritas destacadas" |

---

Feature: HU29 - Inscribirse en eventos
  Como ciudadano
  Quiero inscribirme en futuros eventos relacionados con residuos sólidos
  para participar y colaborar en la comunidad.

Scenario: E1 - Inscripción exitosa
  Given que el usuario selecciona un evento disponible
  When pulsa "Inscribirse"
  Then el sistema registra la inscripción y muestra confirmación

Examples: INPUT
  | Evento |
  | "Limpieza Río" |
Examples: OUTPUT
  | Confirmación |
  | "Inscripción registrada correctamente" |

---

Feature: HU30 - Ver ranking de usuarios
  Como ciudadano
  Quiero ver un ranking de los usuarios más activos
  para motivarme a participar más.

Scenario: E1 - Visualización del ranking general
  Given que el usuario accede a "Ranking de usuarios"
  When el sistema carga datos
  Then muestra lista ordenada por cantidad de reportes verificados

Examples: INPUT
  | Filtro |
  | General |
Examples: OUTPUT
  | Ranking |
  | "Lista de usuarios ordenada" |

---

Feature: HU31 - Recibir insignias por logros
  Como ciudadano
  Quiero recibir insignias al alcanzar logros
  para sentirme motivado a seguir contribuyendo.

Scenario: E1 - Obtención de la primera insignia
  Given que el usuario completa y su reporte es verificado
  When el sistema valida el logro
  Then otorga la insignia "Primer Reporte" y muestra felicitación

Examples: INPUT
  | Acción |
  | Primer reporte verificado |
Examples: OUTPUT
  | Insignia |
  | "Primer Reporte" otorgada |

---

Feature: HU32 - Desbloquear niveles
  Como ciudadano
  Quiero desbloquear niveles según mi participación
  para sentir progreso y reconocimiento.

Scenario: E1 - Aumento de nivel por reportes verificados
  Given que el usuario alcanzó el número requerido de reportes
  When se verifica uno nuevo
  Then el sistema incrementa su nivel y notifica al usuario

Examples: INPUT
  | ReportesVerificados |
  | 10 |
Examples: OUTPUT
  | Nivel |
  | "Nivel 2 desbloqueado" |

---

Feature: HU33 - Canjear puntos por reconocimientos
  Como ciudadano
  Quiero canjear puntos por reconocimientos o recompensas
  para obtener incentivos por mi participación.

Scenario: E1 - Canjeo de puntos del usuario
  Given que el usuario tiene puntos suficientes
  When accede a "Canjear puntos" y confirma canje
  Then el sistema descuenta puntos y registra el canje

Examples: INPUT
  | Puntos |
  | 200 |
Examples: OUTPUT
  | Resultado |
  | "Canje realizado, puntos descontados" |

---

Feature: HU34 - Publicar logros
  Como usuario activo
  Quiero publicar mis logros obtenidos por actividades ambientales
  para compartir mis avances con la comunidad.

Scenario: E1 - Logros disponibles para compartir
  Given que el usuario tiene logros disponibles
  When accede a "Publicar logro"
  Then el sistema muestra los logros y opciones de privacidad para publicar

Examples: INPUT
  | Logro |
  | "Primer Reporte" |
Examples: OUTPUT
  | Acción |
  | "Publicación preparada para compartir" |

---

Feature: HU35 - Crear cuenta con Google
  Como usuario nuevo
  Quiero registrarme con mi cuenta Google
  para crear mi perfil de forma rápida y segura.

Scenario: E1 - Registro exitoso con Google
  Given que el usuario selecciona "Continuar con Google" y autoriza
  When el sistema recibe los datos de Google
  Then crea la cuenta y muestra "Cuenta creada exitosamente"

Examples: INPUT
  | CuentaGoogle |
  | user@gmail.com |
Examples: OUTPUT
  | Mensaje |
  | "Cuenta creada exitosamente" |

Scenario: E2 - Cancelación del permiso de Google
  Given que el usuario cancela la autorización
  When la app detecta la cancelación
  Then muestra "No se pudo crear la cuenta"

Examples: INPUT
  | Acción |
  | Cancelar autorización |
Examples: OUTPUT
  | Mensaje |
  | "No se pudo crear la cuenta" |

---

Feature: HU36 - Iniciar sesión
  Como usuario registrado
  Quiero iniciar sesión con mis credenciales o Google
  para acceder a mis reportes y perfil.

Scenario: E1 - Inicio de sesión exitoso
  Given que el usuario ingresa credenciales válidas o usa Google autorizado
  When envía el formulario de login
  Then el sistema lo redirige al inicio de la aplicación

Examples: INPUT
  | Email           | Password |
  | user@mail.com   | ******** |
Examples: OUTPUT
  | Resultado |
  | "Inicio de sesión exitoso" |

Scenario: E2 - Credenciales incorrectas
  Given que el usuario ingresa credenciales inválidas
  When intenta iniciar sesión
  Then el sistema muestra "Usuario o contraseña incorrecta"

Examples: INPUT
  | Email         | Password    |
  | user@mail.com | wrongpass   |
Examples: OUTPUT
  | Mensaje |
  | "Usuario o contraseña incorrecta" |

---

Feature: HU37 - Editar perfil
  Como usuario
  Quiero editar mis datos personales
  para mantener mi información actualizada.

Scenario: E1 - Edición y guardado exitoso
  Given que el usuario modifica nombre, distrito, correo o foto
  When presiona "Guardar"
  Then el sistema actualiza datos y muestra "Perfil actualizado exitosamente"

Examples: INPUT
  | Campo   | NuevoValor       |
  | Nombre  | "María López"    |
Examples: OUTPUT
  | Mensaje |
  | "Perfil actualizado exitosamente" |

Scenario: E2 - Cancelación de cambios
  Given que el usuario hace cambios pero selecciona "Cancelar"
  When confirma la cancelación
  Then los cambios no se guardan y regresa a la vista anterior

Examples: INPUT
  | Acción |
  | Cancelar |
Examples: OUTPUT
  | Resultado |
  | "Cambios descartados" |

---

Feature: HU38 - Recuperar contraseña
  Como usuario que olvidó su contraseña
  Quiero restablecerla
  para recuperar el acceso a mi cuenta.

Scenario: E1 - Solicitud de recuperación exitosa
  Given que el usuario solicita recuperación e ingresa un correo válido
  When el sistema verifica la cuenta
  Then envía un correo con código y muestra confirmación

Examples: INPUT
  | Email |
  | user@mail.com |
Examples: OUTPUT
  | Mensaje |
  | "Correo enviado con instrucciones" |

Scenario: E2 - Correo no registrado
  Given que el usuario ingresa un correo no registrado
  When solicita recuperación
  Then el sistema muestra "Correo no registrado"

Examples: INPUT
  | Email |
  | noexist@mail.com |
Examples: OUTPUT
  | Mensaje |
  | "Correo no registrado" |

Scenario: E3 - Validación del código
  Given que el usuario recibe código de recuperación
  When ingresa el código correcto
  Then el sistema permite establecer nueva contraseña

Examples: INPUT
  | Código |
  | 123456 |
Examples: OUTPUT
  | Resultado |
  | "Código validado, ingrese nueva contraseña" |

Scenario: E4 - Restablecimiento exitoso
  Given que el usuario ingresa nueva contraseña válida
  When confirma el cambio
  Then el sistema guarda la contraseña y muestra "Contraseña actualizada con éxito"

Examples: INPUT
  | NuevaContraseña |
  | NuevaPass123     |
Examples: OUTPUT
  | Mensaje |
  | "Contraseña actualizada con éxito" |

---

Feature: HU39 - Configurar preferencias del sistema
  Como usuario
  Quiero configurar mis notificaciones, idioma y modo de visualización
  para personalizar mi experiencia.

Scenario: E1 - Cambio de idioma exitoso
  Given que el usuario selecciona idioma "Inglés"
  When confirma el cambio
  Then la interfaz se actualiza y muestra "Saved preferences"

Examples: INPUT
  | Idioma |
  | Inglés |
Examples: OUTPUT
  | Mensaje |
  | "Saved preferences" |

Scenario: E2 - Activar modo oscuro
  Given que el usuario activa el modo oscuro
  When aplica la preferencia
  Then la interfaz cambia inmediatamente

Examples: INPUT
  | Preferencia |
  | Modo oscuro |
Examples: OUTPUT
  | Resultado |
  | "Modo oscuro activado" |

Scenario: E3 - Restaurar configuración predeterminada
  Given que el usuario presiona "Restaurar configuración"
  When confirma la acción
  Then el sistema vuelve a valores iniciales y muestra confirmación

Examples: INPUT
  | Acción |
  | Restaurar |
Examples: OUTPUT
  | Mensaje |
  | "Preferencias restauradas" |

---

Feature: HU40 - Eliminar cuenta
  Como usuario
  Quiero eliminar mi cuenta permanentemente
  para tener control sobre mis datos.

Scenario: E1 - Eliminación confirmada
  Given que el usuario solicita eliminar su cuenta
  When confirma la acción dos veces
  Then el sistema elimina todos los datos asociados y redirige al inicio

Examples: INPUT
  | Confirmación |
  | Sí, eliminar |
Examples: OUTPUT
  | Mensaje |
  | "Cuenta eliminada correctamente" |

Scenario: E2 - Cancelación de eliminación
  Given que el usuario presiona "Eliminar cuenta"
  When selecciona "Cancelar"
  Then el proceso se detiene y no se eliminan datos

Examples: INPUT
  | Acción |
  | Cancelar |
Examples: OUTPUT
  | Resultado |
  | "Eliminación cancelada" |

---

Feature: HU41 - Contactar soporte técnico
  Como usuario con dudas o errores
  Quiero contactar al soporte técnico
  para recibir asistencia personalizada.

Scenario: E1 - Envío exitoso de solicitud
  Given que el usuario abre "Soporte técnico"
  When completa el formulario y envía
  Then el sistema muestra "Tu solicitud ha sido enviada" y registra fecha/hora

Examples: INPUT
  | Mensaje                       | ImagenOpcional |
  | "Error en subida de foto"     | imagen.jpg     |
Examples: OUTPUT
  | Mensaje |
  | "Tu solicitud ha sido enviada" |

Scenario: E2 - Adjuntar imagen en solicitud
  Given que el usuario adjunta imagen en la solicitud
  When envía el formulario
  Then el sistema incluye la imagen en el registro de la solicitud

Examples: INPUT
  | Imagen |
  | error_screenshot.png |
Examples: OUTPUT
  | Resultado |
  | "Imagen adjunta en la solicitud" |

---

Feature: HU42 - Consultar preguntas frecuentes (FAQ)
  Como usuario con dudas
  Quiero acceder a una lista de preguntas frecuentes
  para resolver mis inquietudes sin contactar a soporte.

Scenario: E1 - Consulta exitosa
  Given que el usuario abre "Ayuda y soporte" > "FAQ"
  When selecciona una pregunta
  Then se despliega la respuesta completa

Examples: INPUT
  | Pregunta |
  | "¿Cómo reporto?" |
Examples: OUTPUT
  | Respuesta |
  | "Paso 1: ..." |

Scenario: E2 - Búsqueda sin resultado
  Given que el usuario usa el buscador interno con palabras clave
  When no hay coincidencias
  Then muestra "No se encontraron coincidencias"

Examples: INPUT
  | PalabrasClave |
  | "xyzabc" |
Examples: OUTPUT
  | Mensaje |
  | "No se encontraron coincidencias" |

---

Feature: HU43 - Enviar sugerencias de mejora
  Como usuario de la aplicación
  Quiero enviar sugerencias sobre cómo mejorar los servicios
  para contribuir al desarrollo de la aplicación.

Scenario: E1 - Envío de sugerencia de mejora
  Given que el usuario accede a "Enviar sugerencia"
  When completa título y descripción y envía
  Then el sistema confirma el envío y registra la sugerencia

Examples: INPUT
  | Título                | Descripción                 |
  | "Mejorar filtros"     | "Agregar filtro por horario" |
Examples: OUTPUT
  | Mensaje |
  | "Sugerencia enviada y registrada" |

Scenario: E2 - Ver historial de sugerencias
  Given que el usuario accede a su historial de sugerencias
  When solicita ver estado
  Then el sistema muestra el estado y detalles de cada sugerencia

Examples: INPUT
  | Usuario |
  | user_88 |
Examples: OUTPUT
  | Historial |
  | Lista de sugerencias con estado |

---

Feature: HU44 - Acceder a tips ecológicos
  Como ciudadano
  Quiero acceder a consejos ecológicos
  para aprender buenas prácticas ambientales.

Scenario: E1 - Consulta de tips
  Given que el usuario abre "Tips ecológicos"
  When navega entre categorías
  Then puede visualizar texto e imagen de cada tip

Examples: INPUT
  | Categoría |
  | Reciclaje |
Examples: OUTPUT
  | Tip |
  | "Reduce el plástico usando botellas reutilizables" |

Scenario: E2 - Actualización de tips
  Given que el sistema recibe nuevos contenidos
  When el usuario refresca la sección
  Then se muestran los nuevos tips disponibles

Examples: INPUT
  | Acción |
  | Refrescar |
Examples: OUTPUT
  | Resultado |
  | "Nuevos tips listados" |

---

Feature: HU45 - Consultar impactos ambientales
  Como ciudadano
  Quiero consultar los impactos ambientales que genera la acumulación de basura
  para comprender la importancia de reportar estos puntos críticos.

Scenario: E1 - Visualización informativa
  Given que el usuario accede a "Impactos ambientales"
  When selecciona un tema
  Then el sistema muestra información y gráficos relevantes

Examples: INPUT
  | Tema |
  | "Contaminación del agua" |
Examples: OUTPUT
  | Visualización |
  | "Gráficos y datos mostrados" |

Scenario: E2 - Actualización de datos
  Given que la base de datos se actualiza
  When el usuario vuelve a ingresar a la sección
  Then se muestran los datos más recientes

Examples: INPUT
  | Evento |
  | Actualización DB |
Examples: OUTPUT
  | Resultado |
  | "Datos actualizados" |

---

Feature: HU46 - Ver noticias ambientales
  Como usuario
  Quiero acceder a noticias y eventos ecológicos locales
  para mantenerme informado sobre acciones ambientales.

Scenario: E1 - Visualización de noticias
  Given que el usuario selecciona "Noticias ambientales"
  When accede a la sección
  Then muestra lista de artículos con título, fuente y fecha

Examples: INPUT
  | Filtro |
  | Local |
Examples: OUTPUT
  | Lista |
  | "Artículos mostrados" |

Scenario: E2 - Filtrado por categoría
  Given que el usuario selecciona una categoría
  When el sistema aplica el filtro
  Then muestra noticias de esa categoría

Examples: INPUT
  | Categoría |
  | Reciclaje |
Examples: OUTPUT
  | Resultado |
  | "Noticias filtradas" |

Scenario: E3 - Abrir enlace externo
  Given que el usuario abre una noticia
  When presiona "Ver más"
  Then se abre el enlace original en el navegador

Examples: INPUT
  | Acción |
  | Ver más |
Examples: OUTPUT
  | Resultado |
  | "Navegador abierto con artículo" |

---

Feature: HU47 - Participar en retos ecológicos
  Como usuario
  Quiero participar en retos ecológicos
  para mejorar mis hábitos ambientales.

Scenario: E1 - Unión a un reto
  Given que el usuario selecciona un reto y confirma participación
  When la app registra la unión
  Then muestra progreso inicial del reto

Examples: INPUT
  | Reto |
  | "Recicla 5 días" |
Examples: OUTPUT
  | Confirmación |
  | "Inscrito en reto" |

Scenario: E2 - Registro de progreso
  Given que el usuario marca una tarea completada
  When el sistema registra la acción
  Then actualiza porcentaje de progreso y puede otorgar insignia

Examples: INPUT
  | Tarea |
  | "Separar plástico" |
Examples: OUTPUT
  | Resultado |
  | "Progreso actualizado" |

Scenario: E3 - Finalización del reto
  Given que el usuario completa todas las tareas
  When se registra la última acción
  Then el sistema marca reto como completado y otorga recompensa

Examples: INPUT
  | Estado |
  | Completado |
Examples: OUTPUT
  | Recompensa |
  | "Insignia otorgada" |

---

Feature: HU48 - Recibir recordatorios de hábitos saludables
  Como usuario
  Quiero recibir recordatorios sobre prácticas ecológicas y saludables
  para mantener hábitos sostenibles.

Scenario: E1 - Envío programado de recordatorios
  Given que el usuario configura frecuencia (diaria/semanal)
  When se cumple el horario establecido
  Then el sistema envía un recordatorio con consejo ecológico

Examples: INPUT
  | Frecuencia |
  | Diaria |
Examples: OUTPUT
  | Mensaje |
  | "Recuerda reutilizar bolsas" |

Scenario: E2 - Desactivación de recordatorios
  Given que el usuario desactiva recordatorios
  When llega la hora programada
  Then no se envía notificación

Examples: INPUT
  | Preferencia |
  | Desactivada |
Examples: OUTPUT
  | Resultado |
  | "Sin notificación" |

---

Feature: HU49 - Visualizar mi progreso ecológico
  Como usuario
  Quiero visualizar un resumen de mis acciones ecológicas
  para conocer mi impacto positivo en la comunidad.

Scenario: E1 - Visualización de progreso
  Given que el usuario accede a su perfil ecológico
  When el sistema carga sus métricas
  Then muestra panel con gráficos y totales mensuales

Examples: INPUT
  | Usuario |
  | user_99 |
Examples: OUTPUT
  | Panel |
  | "Gráficos mensuales y totales" |

Scenario: E2 - Actualización automática
  Given que el usuario completa una acción nueva
  When el sistema la registra
  Then las estadísticas del panel se actualizan automáticamente

Examples: INPUT
  | Acción |
  | Reporte verificado |
Examples: OUTPUT
  | Resultado |
  | "Panel actualizado" |

Scenario: E3 - Compartir progreso
  Given que el usuario selecciona "Compartir mi progreso"
  When confirma la acción
  Then el sistema genera publicación compatible con redes sociales

Examples: INPUT
  | Acción |
  | Compartir progreso |
Examples: OUTPUT
  | Resultado |
  | "Publicación generada" |

---

Feature: HU50 - Compartir mis logros verdes
  Como usuario
  Quiero compartir mis logros ecológicos en redes sociales
  para inspirar a otras personas.

Scenario: E1 - Compartir logro completado
  Given que el usuario visualiza un logro en su perfil
  When pulsa "Compartir"
  Then el sistema genera una vista previa con imagen, descripción y enlace

Examples: INPUT
  | Logro |
  | "Reto completado" |
Examples: OUTPUT
  | Vista previa |
  | "Preview generada" |

Scenario: E2 - Selección de red social
  Given que la vista previa está lista
  When el usuario selecciona una red social
  Then se abre la interfaz de publicación correspondiente con el contenido cargado

Examples: INPUT
  | Red |
  | Instagram |
Examples: OUTPUT
  | Resultado |
  | "Interfaz de publicación abierta" |

Scenario: E3 - Confirmación de publicación
  Given que el usuario completa la publicación
  When la acción finaliza correctamente
  Then el sistema muestra "Publicación realizada con éxito"

Examples: INPUT
  | Acción |
  | Publicar |
Examples: OUTPUT
  | Mensaje |
  | "Publicación realizada con éxito" |
