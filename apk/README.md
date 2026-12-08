# WV Banner — base do APK

Código-fonte do aplicativo Android do WV Banner (criador de banner de frases
para Instagram). A versão web é o `index.html` na raiz deste repositório e
usa a mesma base de `apk/app/assets/index.html`.

## Estrutura
- `app/assets/index.html` — o aplicativo inteiro (temas, frases, foto, filtros, OCR, baixar PNG)
- `app/src/com/wv/bannerfrases/MainActivity.java` — WebView Android (JavaScript + DOM storage, salvar PNG e seletor de foto nativos)
- `app/AndroidManifest.xml` — pacote `com.wv.bannerfrases`, nome na tela "WV Banner", minSdk 24, targetSdk 34
- `app/res/` — cores e adaptive icon (PNGs dos ícones gerados a partir da logo WV Banner)
- `build.sh` — compilação manual com aapt2 + javac + d8 + zipalign + apksigner

## Como compilar
Requer JDK 17 e Android SDK (platform 34 + build-tools 34). Ajuste os
caminhos no início do `build.sh` e rode `bash build.sh`.
O APK é assinado com chave de debug (instalação por sideload).
O OCR (extrair texto de imagem) precisa de internet na hora de usar.
