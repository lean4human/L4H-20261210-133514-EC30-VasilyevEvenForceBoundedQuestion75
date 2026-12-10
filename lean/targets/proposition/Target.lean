import Mathlib.Data.Set.Basic
import Mathlib.Logic.Function.Iterate

open scoped Function

/-- The even positive integers inside the natural numbers. -/
def VasilyevQuestion75.evenPositives : Set ℕ := {x | 0 < x ∧ x % 2 = 0}

/-- The ceiling of three halves, written using natural number division. -/
def VasilyevQuestion75.U (x : ℕ) : ℕ := (3 * x + 1) / 2

/-- The ceiling of one half, written using natural number division. -/
def VasilyevQuestion75.D (x : ℕ) : ℕ := (x + 1) / 2

/-- Vasilyev's map goes up at the members of S and down elsewhere. -/
noncomputable def VasilyevQuestion75.T (S : Set ℕ) (x : ℕ) : ℕ := by
  classical
  exact if x ∈ S then VasilyevQuestion75.U x else VasilyevQuestion75.D x

/-- The even-number question in Question 7.5 of arXiv:2611.20344v2, p. 33. -/
def wishpool_target_prop : Prop :=
  ∀ S : Set ℕ, S ⊆ VasilyevQuestion75.evenPositives →
    ∀ x : ℕ, 0 < x →
      ∃ M : ℕ, ∀ n : ℕ, (VasilyevQuestion75.T S)^[n] x ≤ M
