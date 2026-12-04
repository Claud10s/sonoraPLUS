book-title = Biblioteca de letras y monitor de escuchas

book-personal = Guardada localmente

book-personal-source = Local · { $source }

book-imported-source = Importada

book-edited-source = Editada por ti

book-search = Buscar canciones, artistas o plataformas

book-line-text = Línea de la letra

book-time = mm:ss.mmm

book-all = Todas las canciones

book-missing = Sin letra guardada

book-plain = Letras planas

book-conflicts = Revisiones en conflicto

book-previous = Anterior

book-next = Siguiente

book-count = { $count ->
    [one] Una canción
   *[other] { $count } canciones
    }

book-row = { $provider } · Escuchas: { $count } · Total del tema vinculado: { $total } · Inicios anteriores: { $previous }

book-last-played = Última escucha: { $time }

book-never = Sin escuchas completas registradas

book-not-found = No encontrada

book-unchecked = Sin consultar

book-backed-up = En el último respaldo

book-local = Local

book-not-saved = Sin guardar

book-edit = Abrir editor

book-close-editor = Volver a la lista

book-use-reference = Usar como referencia

book-select-song = Elige una canción para importar, editar o sincronizar su letra.

book-origin = Fuente original: { $source }

book-play = Reproducir esta versión

book-pause = Pausar / continuar

book-find = Buscar en proveedores

book-import = Importar TXT / LRC / JSON

book-export = Exportar letra guardada

book-paste = Pegar letra

book-discard = Descartar borrador / cargar guardada

book-reference = Referencia: { $title } ({ $provider })

book-link = Vincular como el mismo tema

book-copy-text = Copiar solo el texto de referencia

book-copy-timing = Copiar referencia con sus tiempos

book-unlink = Separar esta versión

book-editor-help = Pega o importa la letra y marca cada línea al comenzar. Usa Palabras para capturarlas individualmente. Puedes ajustar los tiempos como mm:ss.mmm. Copia los tiempos solo después de comprobar que ambas grabaciones coinciden.

book-stamp = Marcar siguiente línea / palabra ahora

book-earlier = Adelantar −0,1 s

book-later = Retrasar +0,1 s

book-restart-stamps = Reiniciar captura de líneas

book-add-line = Agregar línea

book-save = Guardar letra y tiempos

book-save-plain = Guardar como texto plano

book-capture-position = Siguiente línea: { $line } · Reproductor: { $time }

book-words = Preparar tiempos por palabra

book-remove-line = Quitar línea

book-capture-word = Marcar palabra ahora

book-versions = { $count ->
    [one] Una revisión guardada
   *[other] { $count } revisiones guardadas
    }

book-conflict-help = Hay revisiones distintas de esta letra. Puedes conservar una de ellas; las anteriores seguirán disponibles.

book-version = Conservar { $source } · { $time } · { $kind }

book-cloud-help = Crea un archivo comprimido .json.gz con tus letras, tiempos y revisiones. Puedes guardarlo en una carpeta de Google Drive o OneDrive, o subirlo desde su página web. Para recuperarlo, selecciona el archivo en una carpeta sincronizada o descárgalo primero. Sonora no solicita permisos de nube ni realiza conexiones o respaldos automáticos. Cargar un respaldo incorpora lo que falta y conserva tu selección local.

book-cloud = Respaldos de letras

book-guide = Cómo usar

book-folder = Carpeta de letras

book-folder-choose = Elegir carpeta de letras…

book-folder-refresh = Guardar archivos faltantes

book-folder-path = Biblioteca de archivos: { $path }

book-folder-error = No se pudieron guardar todos los archivos de letras. La biblioteca interna se conserva. Revisa la carpeta y pulsa Guardar archivos faltantes.

book-folder-help = Las letras recibidas y sus alternativas se conservan automáticamente en Documentos/SonoraLetras, o en la carpeta que elijas. Se crean TXT para texto plano, LRC para letras sincronizadas y JSON para conservar todos los detalles. No se reemplazan archivos existentes ni tu selección de letra. Guardar archivos faltantes recupera copias eliminadas; para usar cambios hechos fuera de Sonora, importa el archivo en el editor.

book-now = Canción actual

book-loading = Cargando la biblioteca permanente…

book-working = Procesando…

book-error = La operación falló. Tus letras guardadas se conservan. Consulta el registro de la aplicación y vuelve a intentarlo.

book-count-rule = Una escucha cuenta después de 30 segundos de reproducción, o la mitad del tema si dura menos de un minuto. Los inicios anteriores se recuperan del historial conservado y se muestran aparte. Las versiones vinculadas comparten un total, nunca sus tiempos automáticamente.

book-unsaved = Guarda o descarta el borrador antes de cambiar de canción o cargar otra versión.

book-invalid = La letra está vacía, no se puede leer o es demasiado grande.

book-invalid-times = Revisa los tiempos de cada línea y palabra. Deben estar ordenados y las palabras deben coincidir con el texto de su línea.

book-play-selected = Reproduce esta versión exacta de la canción antes de capturar los tiempos.

book-reload-after-import = Cuando termine la operación, usa Cargar guardada para editar la letra guardada.

book-saving = Guardando… Espera a que termine la operación antes de cerrar Sonora.

book-saved = Letra guardada localmente.

lyrics-select-source = Elegir proveedor de letras

lyrics-no-sources = Aún no hay fuentes de letras disponibles para esta canción

lyrics-kind-words = Por palabra

lyrics-kind-lines = Por línea

lyrics-kind-plain = Texto plano

lyrics-source-option = { $source } · { $kind }

floating-lyrics-title = Letras flotantes

settings-lyrics-account-title = Cuenta de Spotify para letras

settings-lyrics-account-connect = Conectar Spotify

settings-lyrics-account-disconnect = Desconectar cuenta

settings-lyrics-account-cancel = Cancelar conexión

settings-lyrics-account-detail = Experimental: conecta una cuenta separada para buscar letras. La disponibilidad depende del acceso que permita Spotify a tu cuenta. Tu servicio de reproducción se mantiene. Activa Spotify en las fuentes de letras.

settings-lyrics-account-failed = La conexión con Spotify falló o se canceló. Intenta conectar de nuevo.

floating-lyrics-one-line = 1

floating-lyrics-three-lines = 3

floating-lyrics-lines = Alternar entre una y tres líneas de letra

floating-lyrics-next-source = Cambiar a la siguiente fuente de letra disponible

floating-lyrics-open = Mostrar u ocultar letras flotantes

floating-lyrics-close = Cerrar letras flotantes

floating-lyrics-sources = Elegir fuente de la letra

floating-lyrics-source-option = { $source } — { $quality }

floating-lyrics-worded = Karaoke palabra por palabra

floating-lyrics-synced = Sincronizada por líneas

floating-lyrics-plain = Texto sin sincronización

floating-lyrics-no-sources = No hay fuentes disponibles para esta canción

book-backup = Crear respaldo comprimido…

book-restore = Cargar respaldo…

book-backup-created = Respaldo creado. Puedes subir este archivo a tu nube cuando quieras.

book-backup-restored = Respaldo cargado. Se incorporaron las revisiones faltantes y se conservaron las selecciones locales.

book-backup-last = Último archivo de respaldo: { $path } · Creado: { $time }
# trouble
