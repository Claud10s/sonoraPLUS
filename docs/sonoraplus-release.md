# Verificación y publicación de sonoraPLUS

## Spotify independiente

La conexión utiliza una cuenta separada de la reproducción. No se ha validado todavía
el acceso real con la cuenta del usuario, ni se garantiza acceso con Spotify Free.
El 19 de octubre de 2026 se pospuso la autorización a petición del usuario.

Para comprobar autorización y búsqueda de letras sin iniciar reproducción:

```powershell
cargo run --locked --package probe --example spotify-lyrics-check -- --login "Shape of You" "Ed Sheeran" 234
```

Completa personalmente el inicio de sesión en el navegador. Para reutilizar la cuenta
guardada, omite `--login`. Puedes sustituir título, artista y duración por otra canción.
La comprobación exige credenciales de la cuenta independiente y no usa como sustituto
la cuenta de reproducción. Solo muestra el resultado, nunca tokens ni el texto de la letra.
Una respuesta sin coincidencias no demuestra que la cuenta carezca de acceso: prueba
otra canción cuya letra esté disponible. Una autorización correcta tampoco demuestra
por sí sola que se puedan obtener letras; deben pasar ambas etapas.

## Publicación de Windows

La versión de sonoraPLUS tiene numeración propia a partir de 0.43.1, basada en Sonora
0.43.0. La actualización 0.51.1 integra `sonorahq/sonora` main hasta `5e63204b`,
conservando las funciones propias de letras y respaldos. Los tags nuevos usan `sonora-plus-X.Y.Z`; los tags históricos con fecha se conservan.
El actualizador solo consulta `Claud10s/sonoraPLUS` y compara tags numerados de esta variante.
El EXE portátil abre la página de la publicación para descargar la siguiente versión.
No reemplaza automáticamente el ejecutable en uso ni instala el Sonora original.

1. Actualiza la versión del workspace y las notas de cambios.
2. Ejecuta formato, comprobación, Clippy y las pruebas existentes.
3. Ejecuta `cargo build --release --locked --package sonora`.
4. Guarda y sube el commit; empaqueta con `packaging/windows/package-sonoraplus.ps1`.
5. Publica con `packaging/windows/publish-sonoraplus.ps1 -PackageDirectory <carpeta> -NotesPath <notas.md>`.
   Usa la autenticación de Git y publica EXE, ZIP, `SHA256SUMS` y `manifest.json`.
   Primero carga un borrador y solo lo publica cuando coinciden tamaños y hashes.
6. Comprueba los SHA-256 de los archivos publicados y que la versión sea la última.

El paquete incluye la guía de letras y las licencias. El manifiesto identifica versión,
commit y hashes; el EXE contiene también su versión en los recursos de Windows.
