variable (P Q : Prop)

/-
# Tactics

A estrutura de uma demonstração no Lean é muito parecida com a nossa de FMC: um programminha, linha por linha, com dados e alvos.
-/

theorem id_mul -- keyword que marca o início do meu teorema
  : ∀(a : Int), 1 * a = a -- Alvo da minha demostração
:= by -- keyword que marca o início da minha demonstração
  sorry -- placeholder

/-
A diferença está só na sintaxe dos comandos (que o Lean chama de táticas)

Cada raça de Prop continua tendo uma forma de usar e uma forma de atacar

# P → Q
- Para atacar:
  - no papel:
  - no Lean : intro p_implica_q

- Para usar:
  - no papel:
  - no Lean: p_implica_q p

# P ∧ Q
- Para atacar:
  - no papel:
  - no Lean: apply And.intro

- Para usar
  - no papel:
  - no Lean:
    have _ := _.left
    have _ := _.right
-/

theorem prop_id
  : P ∧ (P → Q) → P ∧ Q
:= by
  sorry

/-
# P ∨ Q
- Para atacar:
  - no papel:
  - no Lean:
    apply Or.inl
    apply Or.inr

- Para usar
  - no papel:
  - no Lean:
    cases _ with
-/
theorem or_comut
  : P ∨ Q → Q ∨ P
:= by
  sorry

/-
# ∃(x : Type), φ(x)
- Para atacar:
  - no Papel:
  - no Lean:

- Para usar:
  - no Papel:
  - no Lean:
-/


