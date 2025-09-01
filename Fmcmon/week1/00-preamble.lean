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


def Var : Type := sorry
def Real : Type := sorry
def Set : Type → Type := sorry
def Cmd : Type := sorry
def Person : Type := sorry
def City : Type := sorry
def Country : Type := sorry
def Lang : Type := sorry

def fmc24_1 : Prop → Cmd := sorry
notation "Suponha" " __" => fmc24_1

def fmc24_2 [Add N] : Prop × (N × N → N) × (N → Prop) → Prop := sorry
notation "Se " "__," " então " "x" "__" " y " "é " "__" => fmc24_2

def fmc24_3 : Person × Nat → Prop := sorry
notation "Na " " casa "  " de " "__" " tem " "__" " gatos " => fmc24_3

def fmc24_4 : Person × City × Nat → Prop := sorry
notation "__" " mora " " em " "__," " junto " " com " "__" " habitantes" => fmc24_4

def fmc24_5 : Var × Type × Prop → Prop := sorry
notation "Existe " "__:__" "tal" "que" "__" => fmc24_5

def fmc24_6 : Type → Cmd := sorry
notation "Seja" "x" ":" "__" "tal" "que" "x=x" => fmc24_6

def fmc24_7 : Prop × Person → Cmd := sorry
notation "Como" "__," "logo" "__" "é" "inocente" => fmc24_7

def fmc24_8 : Type × Int × Int → Cmd := sorry
notation "n|m" "⇐≝⇒" "(∃k" ":" "__" ")[" "__=__]" => fmc24_8

def fmc23_1 : Person → Prop := sorry
notation "um" "amigo" "de" "__" "fala" "grego" => fmc23_1

def fmc23_2 : Person × Lang × Nat → Prop := sorry
notation "__" "fala" "__" "e" "mais" "__" "linguas" "fluentemente" => fmc23_2

def fmc23_3 : Var × Prop → Prop := sorry
notation "Para" "todo" "__:Int," "__" => fmc23_3

def fmc23_6 [Add N] : Prop × N × (N → Prop) → Prop := sorry
notation "Se" "__," "então" "__+1" "é" "__" => fmc23_6

def fmc23_7 : Prop × Int → Cmd := sorry
notation "Como" "__," "logo" "__" "é" "par" => fmc23_7

def fmc22_1 : Person × Lang → Prop := sorry
notation "A" "mãe" "de" "__" "fala" "__" => fmc22_1

def fmc22_2 : Var × Prop → Cmd := sorry
notation "Seja" "__:Int" "tal" "que" "__" => fmc22_2

def fmc22_4 : Person := sorry
notation "a" "irmã" "de" "Thanos" => fmc22_4

def fmc22_6 : Prop → Cmd := sorry
notation "Como" "__," "logo" "p+1" "é" "par" => fmc22_6

def fmc22_8 : City × Nat → Prop := sorry
notation "A" "cidade" "__" "tem" "__" "habitantes" => fmc22_8
