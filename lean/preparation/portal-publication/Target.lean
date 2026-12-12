import Mathlib

def wishpool_target_prop : Prop :=
  ∃ R : ℝ, ∀ (d : ℕ) (A : Matrix (Fin d) (Fin d) (Quaternion ℝ))
      (n : ℕ) (a : Fin (n + 1) → Quaternion ℝ),
    let vectorNorm := fun x : Fin d → Quaternion ℝ =>
      Real.sqrt (Finset.univ.sum (fun i : Fin d => ‖x i‖ ^ 2))
    let p := fun z : Quaternion ℝ =>
      Finset.univ.sum (fun k : Fin (n + 1) => a k * z ^ (k : ℕ))
    let applyPolynomial := fun (x : Fin d → Quaternion ℝ) (i : Fin d) =>
      Finset.univ.sum (fun k : Fin (n + 1) => a k * ((A ^ (k : ℕ)).mulVec x) i)
    let numericalRange : Set (Quaternion ℝ) :=
      {z | ∃ x : Fin d → Quaternion ℝ, vectorNorm x = 1 ∧
        z = Finset.univ.sum (fun i : Fin d => star (x i) * (A.mulVec x) i)}
    let operatorNorm : ℝ :=
      sSup {r : ℝ | ∃ x : Fin d → Quaternion ℝ, vectorNorm x ≤ 1 ∧
        r = vectorNorm (applyPolynomial x)}
    let polynomialSupremum : ℝ :=
      sSup (insert 0 {r : ℝ | ∃ z ∈ numericalRange, r = ‖p z‖})
    operatorNorm ≤ R * polynomialSupremum
