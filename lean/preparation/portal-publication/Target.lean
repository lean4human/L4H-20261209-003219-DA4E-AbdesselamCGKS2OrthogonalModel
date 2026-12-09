import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Data.Nat.Choose.Basic

abbrev AbdesselamCGKS2.Spin (N : ℕ) := Metric.sphere (0 : EuclideanSpace ℝ (Fin N)) 1

abbrev AbdesselamCGKS2.Edge (p : ℕ) := {e : Fin p × Fin p // e.1 < e.2}

open AbdesselamCGKS2

/-- Normalize the angular measure induced by Euclidean volume on the unit sphere. -/
noncomputable def AbdesselamCGKS2.spinMeasure (N : ℕ) : MeasureTheory.Measure (Spin N) :=
  let angular := (MeasureTheory.volume : MeasureTheory.Measure (EuclideanSpace ℝ (Fin N))).toSphere
  (angular Set.univ)⁻¹ • angular

/-- Free moment of a monomial in the pair inner products at `p` sites. -/
noncomputable def AbdesselamCGKS2.moment (N p : ℕ) (a : Edge p → ℕ) : ℝ :=
  MeasureTheory.integral (MeasureTheory.Measure.pi (fun _ : Fin p => spinMeasure N))
    (fun σ => ∏ e : Edge p,
      (∑ k : Fin N, (σ e.val.1).val k * (σ e.val.2).val k) ^ a e)

/-- Row-vector multiplication of a coefficient multi-index by the interaction matrix. -/
def AbdesselamCGKS2.shift {m p : ℕ} (V : Fin m → Edge p → ℕ) (α : Fin m → ℕ) : Edge p → ℕ :=
  fun e => ∑ i : Fin m, α i * V i e

/-- Conjecture 1.1, O(N) clause, with coefficients from equation (1). -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ), 3 ≤ N → ∀ (p m : ℕ) (V : Fin m → Edge p → ℕ)
    (a b : Edge p → ℕ) (γ : Fin m → ℕ),
    0 ≤ ∑ α : (i : Fin m) → Fin (γ i + 1),
      let αNat : Fin m → ℕ := fun i => (α i).val
      let β : Fin m → ℕ := fun i => γ i - αNat i
      let r := shift V αNat
      let s := shift V β
      (∏ i : Fin m, (Nat.choose (γ i) (αNat i) : ℝ)) *
        (moment N p (a + b + r) * moment N p s - moment N p (a + r) * moment N p (b + s))
