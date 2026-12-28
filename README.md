# EMBERFALL — Citadel of the Eclipse

Jogo de ação fantasy em 3D para desktop, tablet Android e outros navegadores modernos.

## Jogar no AI Game Maker

1. Abre este projeto no AI Game Maker.
2. Seleciona **Preview**.
3. Quando a tela iniciar, toca em **ENTER THE FRONT**.

Não é necessário terminal, Python, servidor local ou compilação.

A entrada do projeto é `index.html`; o jogo usa módulos JavaScript estáticos e Three.js através do CDN. Alguns ambientes de Preview precisam de acesso à internet para descarregar a biblioteca Three.js.

## Testar num tablet Android

1. Publica ou abre o link do projeto no Preview.
2. Abre esse link no Chrome do tablet.
3. Para instalar como aplicação: abre o menu Chrome → **Adicionar ao ecrã inicial** / **Instalar aplicação**.
4. Toca no ícone de EMBERFALL no ecrã inicial para iniciar em modo tela cheia.

### Controles touch

- Joystick esquerdo: mover.
- Duplo toque no joystick: esquivar.
- Arrastar no lado direito da cena: girar a câmera.
- Tocar num inimigo: bloquear alvo.
- Botões à direita: ataque, habilidades e julgamento.
- O progresso de inventário é guardado localmente no navegador.

## Desenvolvimento

Esta é uma página estática. Mantém `index.html`, `style.css`, `game.js`, `manifest.webmanifest` e `sw.js` na raiz do projeto.
