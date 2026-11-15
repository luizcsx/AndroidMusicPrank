GRADLE_VERSION := 8.7
APP_MODULE := app

GRADLE := $(if $(wildcard ./gradlew),./gradlew,gradle)

.PHONY: wrapper build debug release clean lint test install uninstall help

help:
	@echo "Alvos disponiveis:"
	@echo "  make wrapper    - gera o Gradle Wrapper (gradlew) na versao $(GRADLE_VERSION)"
	@echo "  make build      - compila o APK debug"
	@echo "  make debug      - alias de build"
	@echo "  make release    - compila o APK release (sem assinatura)"
	@echo "  make lint       - roda o lint do Android"
	@echo "  make test       - roda os testes unitarios"
	@echo "  make install    - instala o APK debug no dispositivo/emulador conectado"
	@echo "  make uninstall  - desinstala o app do dispositivo/emulador conectado"
	@echo "  make clean      - limpa os artefatos de build"

wrapper:
	gradle wrapper --gradle-version $(GRADLE_VERSION)

build: debug

debug:
	$(GRADLE) :$(APP_MODULE):assembleDebug

release:
	$(GRADLE) :$(APP_MODULE):assembleRelease

lint:
	$(GRADLE) :$(APP_MODULE):lint

test:
	$(GRADLE) :$(APP_MODULE):test

install:
	$(GRADLE) :$(APP_MODULE):installDebug

uninstall:
	$(GRADLE) :$(APP_MODULE):uninstallAll

clean:
	$(GRADLE) clean
