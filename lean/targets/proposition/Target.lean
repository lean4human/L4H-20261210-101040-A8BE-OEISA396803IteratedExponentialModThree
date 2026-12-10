import Mathlib.Data.Nat.ModEq
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution

open PowerSeries

/-- Compositional iterates of a formal series, starting with the identity series. -/
noncomputable def oeisA396803Iterate (A : PowerSeries ℚ) : ℕ → PowerSeries ℚ
  | 0 => X
  | k + 1 => A.subst (oeisA396803Iterate A k)

/-- The factorial-scaled coefficients of the fixed point follow the index modulo three. -/
def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℚ, constantCoeff A = 0 →
    A = X * (exp ℚ).subst (oeisA396803Iterate A 3) →
      ∀ n : ℕ, 1 ≤ n →
        ∃ a : ℕ, (n.factorial : ℚ) * coeff n A = (a : ℚ) ∧ Nat.ModEq 3 a n
