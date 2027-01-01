# Android Music Prank

Um aplicativo Android básico e personalizável feito para você dar um **fork**, adicionar o áudio que quiser e trollar seus amigos.

---

## Sobre o projeto

O **Android Music Prank** é um projeto simples que permite criar rapidamente um aplicativo Android com um áudio embutido. Ao abrir o app, o som escolhido é reproduzido. Ideal para pegar seus amigos de surpresa.

Graças à integração com o **GitHub Actions**, você não precisa instalar o Android Studio no seu computador para gerar o aplicativo: basta editar os arquivos diretamente pelo navegador e baixar o `.apk` pronto.

---

## Como personalizar e criar o seu APK

Siga os passos abaixo para colocar o seu próprio áudio e gerar o instalador do aplicativo:

### 1. Faça um Fork do repositório
1. No canto superior direito desta página, clique no botão **Fork**.
2. Confirme a criação do repositório na sua conta do GitHub.

### 2. Substitua o arquivo de áudio
1. No seu repositório recém-criado, navegue até `app/src/main/res/raw/`.
2. Exclua ou substitua o arquivo de áudio original pelo seu arquivo `.mp3`.
3. **Importante:** Renomeie o seu arquivo para ter exatamente o mesmo nome do original (`musica.mp3`) para que o código o reconheça automaticamente.
   * *(Opcional)* Se quiser mudar o nome do aplicativo que aparece no celular, edite a tag `app_name` no arquivo `app/src/main/res/values/strings.xml`.

### 3. Gere o APK pelo GitHub Actions
1. Acesse a aba **Actions** no topo do seu repositório.
2. Selecione o workflow de build na lista lateral (ex: `[Nome do Workflow]`) e clique em **Run workflow** (ou aguarde a execução automática após salvar o novo áudio).
3. Quando o processo terminar com um ícone verde (✅), clique na execução concluída e baixe o arquivo `.apk` na seção **Artifacts**.

### 4. Instale no Android
1. Transfira o arquivo `.apk` baixado para o celular.
2. Abra o arquivo e permita a **"Instalação de fontes desconhecidas"** caso o Android solicite.

---

## Compilando localmente (Opcional)

Se preferir rodar ou compilar o projeto no seu próprio computador:

```bash
# Clone o repositório
git clone https://github.com/luizcsx/AndroidMusicPrank

# Entre na pasta do projeto
cd AndroidMusicPrank

# Compile o APK de debug usando o Gradle ou Makefile
./gradlew assembleDebug
# ou
make
```

---

## Aviso

Este projeto foi criado apenas para fins de entretenimento e brincadeiras saudáveis entre amigos. Use com bom senso e respeito.

---

## Licença

Este projeto está licenciado sob a **GNU General Public License v3.0 (GPL-3.0)** — veja o arquivo [LICENSE](LICENSE) para mais detalhes.
