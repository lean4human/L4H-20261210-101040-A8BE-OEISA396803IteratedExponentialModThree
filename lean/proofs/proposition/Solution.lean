-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.IterateExponentialModThree

open PowerSeries
open D5.S1.Recurrence.Residue.IterateExponentialParity (aK AK A_equation fixed_unique)
open D5.S1.Recurrence.Residue.QuarticEGFFixedPoint (iterateComp eCoeff_encode)

theorem wishpool_solution : wishpool_target_prop := by
  intro A hzero heq n hn
  have hfixed : A = X * (exp ℚ).subst (iterateComp A 3) := by
    simpa only [oeisA396803Iterate, iterateComp] using heq
  have hcanonical := A_equation 3
  have hA : A = AK 3 := fixed_unique 3 hzero hcanonical.1 hfixed hcanonical.2
  rw [hA]
  exact ⟨aK 3 n, eCoeff_encode (fun j => (aK 3 j : ℚ)) n,
    D5.S1.Recurrence.Residue.IterateExponentialModThree.result n hn⟩
