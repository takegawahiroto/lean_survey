-- This module serves as the root of the `LeanSurvey` library.
-- Import modules here that should be built as part of the library.
import «LeanSurvey».Basic

/-- ユークリッドの互除法による最大公約数 -/
def gcd (a b : Nat) : Nat :=
  if h : b = 0 then a
  else gcd b (a % b)
termination_by b
decreasing_by
  exact Nat.mod_lt a (Nat.pos_of_ne_zero h)


#check Type 10

#eval (fun x : Nat => x+ 1) 100


def compose {α β γ : Type}
  (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

def compose2 (α β γ : Type)
  (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

#eval compose (fun x : Nat => x+ 1) (fun x : Nat => x* 2) 10

#eval compose2 Nat Nat Nat (fun x : Nat => x+ 1) (fun x : Nat => x* 2) 10

#eval let y := 2 + 2; y*y


def foo := let a := Nat; fun x : a => x + 2
/-
  def bar := (fun a => fun x : a => x + 2) Nat
-/


def double (x)  :=
    x + 1

#eval double 10

-- 定理証明
variable (p q : Prop)
#check p ∨ q → q ∨ p

#check Prop


theorem this_is_name (hP: p)(h : p → q) : q :=
   h hP
