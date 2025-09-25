# Instruções de Montagem do Projeto Godot: No-Fly-Zone MVP (Atualizado)

Este documento detalha os passos para montar o projeto Godot 4.x do jogo "No-Fly-Zone MVP" a partir dos arquivos gerados, incluindo as melhorias incrementais.

## 1. Estrutura de Pastas e Arquivos

Certifique-se de que os arquivos `.tscn` (cenas) e `.gd` (scripts) estejam organizados na pasta raiz do seu projeto Godot, como indicado pelos caminhos `res://` nos nomes dos arquivos.

- `main_menu.tscn`
- `main_menu.gd`
- `player.tscn`
- `player.gd`
- `enemy.tscn`
- `enemy.gd`
- `enemy_fast.tscn`
- `enemy_fast.gd`
- `enemy_tank.tscn`
- `enemy_tank.gd`
- `game.tscn`
- `game.gd`

Você pode criar uma pasta `res://assets/` e colocar um `icon.svg` (o ícone padrão do Godot) lá, ou usar qualquer outra imagem para os placeholders de `TextureRect` e `Sprite2D`.

## 2. Configuração do Mapa de Entradas (Input Map)

1.  Abra seu projeto Godot.
2.  Vá em `Projeto (Project)` -> `Configurações do Projeto (Project Settings)`.
3.  Selecione a aba `Mapa de Entradas (Input Map)`.
4.  Crie as seguintes ações e associe as teclas conforme especificado:
    -   **fire_gun**: Tecla `Espaço`
    -   **fire_missile**: Tecla `Ctrl Esquerdo`
    -   **afterburner**: Tecla `Shift Esquerdo`
    -   **change_view**: Tecla `Enter`

    As ações `ui_up`, `ui_down`, `ui_left`, `ui_right` (setas direcionais) já devem estar configuradas por padrão. Elas serão usadas para o movimento.

## 3. Configuração das Cenas e Conexão de Sinais

### 3.1. main_menu.tscn

Esta cena já está configurada para ter um script `main_menu.gd` anexado ao nó raiz `Control` e as conexões de sinal para os botões `StartButton`, `SettingsButton` e `ExitButton` já estão definidas no arquivo `.tscn`.

**Verificação:**
1.  Abra `main_menu.tscn` no editor Godot.
2.  Selecione o nó `Control` (raiz).
3.  No Inspetor, verifique se `main_menu.gd` está anexado como script.
4.  No painel `Nó (Node)` (geralmente ao lado do Inspetor), selecione a aba `Sinais (Signals)`.
5.  Verifique se os sinais `pressed()` dos botões `StartButton`, `SettingsButton` e `ExitButton` estão conectados aos métodos `_on_StartButton_pressed`, `_on_SettingsButton_pressed` e `_on_ExitButton_pressed` no script `main_menu.gd`.

### 3.2. player.tscn

Esta cena representa o cockpit e a UI do jogador. O script `player.gd` deve ser anexado ao nó raiz `Player`.

**Verificação:**
1.  Abra `player.tscn` no editor Godot.
2.  Selecione o nó `Player` (raiz).
3.  No Inspetor, verifique se `player.gd` está anexado como script.
4.  Os `TextureRect` (CockpitBackground, SpeedometerNeedle, AltimeterNeedle) estão usando `icon.svg` como placeholder. Você pode substituí-los por suas próprias texturas de UI.

### 3.3. enemy.tscn, enemy_fast.tscn, enemy_tank.tscn

Estas cenas representam os inimigos. Os scripts `enemy.gd`, `enemy_fast.gd` e `enemy_tank.gd` devem ser anexados aos seus respectivos nós raiz `Enemy`, `EnemyFast` e `EnemyTank`.

**Verificação:**
1.  Abra `enemy.tscn`, `enemy_fast.tscn` e `enemy_tank.tscn` no editor Godot.
2.  Selecione o nó raiz de cada cena.
3.  No Inspetor, verifique se o script correspondente está anexado.
4.  Os `Sprite2D` estão usando `icon.svg` como placeholder. Você pode substituí-los por suas próprias texturas de inimigo. Note que `enemy_fast.tscn` e `enemy_tank.tscn` já possuem modificações de cor e escala para diferenciação visual.

### 3.4. game.tscn

Esta é a cena principal da missão. Ela instancia o jogador e gerencia os inimigos, além de agora controlar a pontuação.

**Configuração:**
1.  Abra `game.tscn` no editor Godot.
2.  Selecione o nó `Game` (raiz).
3.  No Inspetor, localize as propriedades `enemy_scene`, `enemy_fast_scene` e `enemy_tank_scene` (abaixo de `Script Variables`).
4.  Arraste os arquivos `enemy.tscn`, `enemy_fast.tscn` e `enemy_tank.tscn` do painel `Sistema de Arquivos (FileSystem)` para os slots `[empty]` correspondentes no Inspetor. Isso irá carregar as cenas dos inimigos como `PackedScene`.
5.  O nó `Player` já está instanciado na cena. O script `game.gd` já conecta o sinal `player_died` do jogador.

**Verificação de Sinais (game.gd):**
O script `game.gd` é responsável por conectar os sinais `destroyed` dos inimigos instanciados e o sinal `player_died` do jogador. Essas conexões são feitas via código no método `_ready()` e `start_mission()` do `game.gd`.

## 4. Definir Cena Principal do Projeto

1.  Vá em `Projeto (Project)` -> `Configurações do Projeto (Project Settings)`.
2.  Na aba `Geral (General)`, localize a seção `Aplicação (Application)`.
3.  Em `Executar (Run)`, defina `Cena Principal (Main Scene)` para `res://main_menu.tscn`.

## 5. Executar o Jogo

Agora você pode executar o projeto (pressionando F5 ou o botão de play no editor Godot) para testar o MVP. Você deve ver o menu principal, e ao clicar em "Start Mission", a cena do jogo será carregada com a UI do cockpit e diferentes tipos de inimigos aparecerão. A pontuação será exibida no console a cada inimigo destruído.

