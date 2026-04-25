# 🎮 Game Design Document (GDD)

## 🧭 1. High Concept

Jogo 2D estilo metroidvania focado em exploração e movimentação precisa.
O jogador controla um personagem em um mundo interconectado, desbloqueando habilidades que permitem acessar novas áreas e superar desafios cada vez mais complexos.

Foco principal:

* Movimentação fluida
* Level design desafiador
* Progressão baseada em habilidades

---

## 🎯 2. Experiência do Jogador

O jogador deve sentir:

* Evolução constante
* Satisfação ao dominar mecânicas
* Curiosidade para explorar novas áreas

---

## 🎮 3. Gameplay (Loop principal)

1. Explorar área
2. Encontrar obstáculo
3. Obter nova habilidade ou melhoria
4. Voltar e acessar nova área
5. Repetir

---

## 🕹️ 4. Mecânicas

### Movimentos iniciais:

* Andar
* Pular
* Gravidade

### Movimentos avançados (progressão):

* Pulo duplo
* Dash
* Wall jump
* Escalada

---

## 🧱 5. Estrutura do Mundo

* Mapa dividido em salas conectadas
* Sistema de backtracking
* Checkpoints

Escopo inicial:

* 5 a 10 salas pequenas
* 1 habilidade desbloqueável

---

## 👾 6. Inimigos

Inicial:

* Inimigo simples com movimento padrão (patrulha)

Evolução:

* Inimigos que perseguem
* Inimigos à distância
* Inimigos com padrões de ataque

---

## 🧠 7. Progressão e Sistemas

### Sistema de Level e XP

* Jogador ganha experiência ao derrotar inimigos ou explorar
* Sistema de level que aumenta atributos base

### Atributos do jogador:

* Vida
* Mana
* Dano
* Magia
* Defesa

### Itens:

* Itens permanentes (aumentam atributos de forma definitiva)
* Equipamentos:

  * Aumentam atributos
  * Podem conceder habilidades especiais
  * Funcionam apenas enquanto equipados

---

## 🎨 8. Estilo Visual

* Jogo 2D com sprites
* Estilo inicial simples (possivelmente pixel art)
* Uso de placeholders no início do desenvolvimento

---

## 🔊 9. Áudio

Efeitos sonoros:

* Pulo
* Andar
* Queda
* Ataque
* Dano

Música:

* Música ambiente

---

## 🧑‍💻 10. Tecnologia

* Engine: Godot
* Jogo 2D baseado em cenas
* Possível uso de sistema de física nativo da engine

---

## 🧪 11. MVP (Minimum Viable Product)

* Personagem com movimentação básica
* Sistema de pulo funcional
* 1 mapa com plataformas
* 1 habilidade (ex: dash ou pulo duplo)
* 1 tipo de inimigo
* Sistema básico de dano

---

## 📅 12. Roadmap Inicial

### Fase 1 – Protótipo

* Movimento básico
* Ajuste de física

### Fase 2 – Habilidade

* Implementação de uma habilidade
* Criação de desafio baseado nela

### Fase 3 – Combate

* Adição de inimigos
* Sistema de dano

### Fase 4 – Progressão

* Sistema de XP e level
* Atributos do jogador

### Fase 5 – Expansão

* Novas áreas
* Novas habilidades
* Mais inimigos

---

## 💡 Observações

* Começar simples e evoluir gradualmente
* Focar na qualidade da movimentação antes de expandir conteúdo
* Testar constantemente a experiência do jogador
* Tratar este documento como vivo e iterativo

