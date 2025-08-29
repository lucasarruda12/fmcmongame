import Lean
import Lean.ReservedNameAction
import Lean.Meta.AppBuilder
import Lean.Meta.CollectMVars
import Lean.Meta.Coe
import Lean.Util.CollectLevelMVars
import Lean.Linter.Deprecated
import Lean.Elab.Config
import Lean.Elab.Level
import Lean.Elab.DeclModifiers
import Lean.Elab.PreDefinition.TerminationHint
import Lean.Elab.DeclarationRange
import Lean.Elab.WhereFinally
import Lean.Language.Basic
import Lean.Elab.InfoTree.InlayHints
open Lean.Elab.Term
open Lean

#check Exception

def elabTermEnsuringType' (stx : Syntax) (expectedType? : Option Expr) (catchExPostpone := true) (implicitLambda := true) (errorMsgHeader? : Option String := none) : TermElabM Expr := do
  let e ← elabTerm stx expectedType? catchExPostpone implicitLambda
  try
    withRef stx <| ensureHasType expectedType? e errorMsgHeader?
  catch ex =>
    if (← read).errToSorry && ex matches .error .. then
      throwError "failure"
    else
      throwError "failure"

elab "#typeCheck " termStx:term " : " typeStx:term : command =>
  open Lean Lean.Elab Command Term in
  liftTermElabM
    try
      let tp ← elabType typeStx
      discard $ elabTermEnsuringType' termStx tp
      synthesizeSyntheticMVarsNoPostponing
      logInfo "success"
    catch | _ => throwError "failure"


def Cmd : Type := sorry
def sup : Prop → Cmd := sorry
notation "Suponha" " __" => sup
def ifthenis [Add N] : Prop × (N × N → N) × (N → Prop) → Prop := sorry
notation "Se " "__," " então " "x" "__" " y " "é " "__" => ifthenis
def Person : Type := sorry
def casaGato : Person × Nat → Prop := sorry
notation "Na " " casa "  " de " "__" " tem " "__" " gatos " => casaGato
def City : Type := sorry
def moraJunto : Person × City × Nat → Prop := sorry
notation "__" " mora " " em " "__," " junto " " com " "__" " habitantes" => moraJunto
def Var : Type := sorry
def existe : Var × Type × Prop → Prop := sorry
notation "Existe " "__:__" "tal" "que" "__" => existe
def seja : Type → Cmd := sorry
notation "Seja" "x" ":" "__" "tal" "que" "x=x" => seja
def como : Prop × Person → Cmd := sorry
notation "Como" "__," "logo" "__" "é" "inocente" => como
def divide : Type × Int × Int → Cmd := sorry
notation "n|m" "⇐≝⇒" "(∃k" ":" "__" ")[" "__=__]" => divide
