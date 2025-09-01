import Fmcmon.week1.«00-preamble»

/-
# Proof Assistants: What?

- In computer science and mathematical logic, a proof assistant or interactive theorem prover is a software tool to assist with the *development of formal proofs* <- O que a gente quer aprender a fazer fazer
- by *human–machine collaboration.* <- O que a gente gosta de fazer (como alunos do BTI)
- This involves some sort of *interactive proof editor, or other interface* <- Lean + LSP + seu editor favorito
- with which a human can guide the search for proofs, the details of which are stored in, and some steps provided by, a computer.

# Proof Assistants: Why?

## Checking

- Respostas rápidas e certeza de que não falou besteira (ou talvez tenha falado, o Lean também vai deixar isso bem claro :P).

- Alguém já ouviu falar de TDD?

## Collaborating and having fun

- Os proof-assistants em geral tem uma carinha meio de videogame (se você olhar bem de longe :P)
- Quando se tem uma visão clara do que você precisa para completar uma demonstração, fica mais fácil pedir ajuda e colaborar com os coleguinhas.

A gente vai tentar fazer um pouco dos dois por aqui :D

# Lean: What?

- Lean is a theorem prover and programming language that enables correct, maintainable, and formally verified code

# Lean : Why?

- Linguagem de programação funcional (IRI) + proof assistant (IDMx)!
- Sintaxe totalmente extensiva (metaprogramção <3)!
- TACTICS!!!
- Baseado em Teoria dos Tipos!
-/

#typeCheck (Suponha __) : sorry
#typeCheck Na casa de __ tem __ gatos : sorry
#typeCheck Se __, então x __ y é __ : sorry
#typeCheck __ mora em __, junto com __ habitantes : sorry
#typeCheck Existe __:__ tal que __ : sorry
#typeCheck Seja x : __ tal que x=x : sorry
#typeCheck Como __, logo __ é inocente : sorry
#typeCheck n|m ⇐≝⇒ (∃k : __)[__=__] : sorry
