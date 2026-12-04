![Spoonman Games](http://www.spoonmangames.cl/images/sp-portada.png "Spoonman Games")

# The Legend of Zelda Remade

Este juego es The Legend of Zelda de NES con gráficos de The Legend of Zelda: A Link to the Past de SNES. En su momento fue un juego orientado a experimentar con este género de vídeo juegos, pero finalmente se transformó en un sandbox de ideas reflejadas en la forma de Legend of Zelda.

El Juego no está terminado y no es siquiera un beta, es posible navegar los primeros sectores y escuchar la música de NES o SNES cambiando su reproducción presionando un botón.

## Importante

**Este juego no está en desarrollo, la versión actual es la última y no se planea continuar, ni arreglar bugs ni mejorar ningún aspecto del mismo. Es un proyecto abandonado que sirvió de experimentación en los primeros días de Spoonman Games.**

# Download Test

El test de Zelda Remade es la versión 0.0.26 del juego, te aconsejo revisar los dos siguientes links para bajar y usar correctamente el juego:

* [Link de desgarga](https://github.com/SpoonmanGames/ZeldaRemade/archive/v0.0.26.zip).
* [FAQ de uso](https://github.com/SpoonmanGames/ZeldaRemade/releases/tag/v0.0.26).

# Última versión

La última versión en este repositorio es la v0.0.19 - *¿Qué? ¿Pero no que el test descargable es una versión superior?* - pues este código fuente ha sido rescatado y desempolvado de lo más profundo de mi computador, si en algún momento logro encontrar la última versión del código fuente la subiré a este repositorio.

Los controles y menú son iguales al test por lo que se recomienda revisar la [FAQ de uso](https://github.com/SpoonmanGames/ZeldaRemade/releases/tag/v0.0.26).

# Plataformas

El juego corre con [BennuGD64](https://github.com/humbertodias/BennuGD64), en el navegador y en Nintendo Switch.

# Bajar el código fuente

Para bajar el código fuente tienes dos opciones:

* Bajar directamente los archivos [aquí](https://github.com/SpoonmanGames/ZeldaRemade/archive/master.zip).
* Hacer **Fork** al proyecto en github (necesitas una cuenta de github para hacer esto).

Para ambos casos eres libre de hacer lo que quieras con los archivos, **aunque agradeceríamos mucho que nos nombraras si lo republicas en alguna parte**. Si deseas mejorar este mismo repositorio (usando la segunda opción) siéntete libre de hacer un *pull request*.

## Requerimientos para ejecutar el código fuente

El juego se compila con [BennuGD64](https://github.com/humbertodias/BennuGD64).

macOS y Linux:

```shell
brew install humbertodias/tap/bennugd64
make
make run
```

Windows, con [Scoop](https://scoop.sh/):

```shell
scoop bucket add humbertodias https://github.com/humbertodias/homebrew-tap
scoop install humbertodias/bennugd64
controles_window.bat
```

`controles_window.bat` ejecuta `bgdc -o ZeldaR.dcb ZeldaR.prg` y después `bgdi ZeldaR.dcb`.

`make web` prepara la versión para el navegador. `make web-serve` la publica en local.

`make switch` baja la última release de BennuGD64 para Nintendo Switch, compila `ZeldaR.dcb` y genera `switch/bennugd64.nro` con el juego dentro. Hace falta `bgdc` (el mismo de `make`) y Python 3. Copia ese `.nro` a `sdmc:/switch/` y ábrelo desde el Homebrew Menu. Si ya existe `sdmc:/switch/bennugd64/main.dcb`, el Switch usa ese archivo en lugar del juego dentro del `.nro`; bórralo para volver al que va embebido.

![Spoonman Logo](http://www.spoonmangames.cl/images/sp-logo.png)

No olvides visitar www.spoonmangames.cl y la [página oficial de Facebook](https://www.facebook.com/spoonman.games) dónde puedes preguntar cualquier duda sobre este u otros proyectos.
Entérate de las últimas noticias siguiéndonos en [Facebook](https://www.facebook.com/spoonman.games) o en [Twitter](https://twitter.com/spoonmangames).

Saludos de la Gran Cuchara!
