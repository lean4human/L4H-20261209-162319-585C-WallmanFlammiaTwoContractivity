import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.LinearAlgebra.Matrix.Vec
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.SpecificCodomains.Pi
import Mathlib.Topology.Algebra.Star.Unitary

open Matrix MeasureTheory TopologicalSpace
open scoped BigOperators ComplexOrder Matrix.Norms.Elementwise

local instance wf1404UnitaryCompactSpace (I : Type*) [Fintype I] [DecidableEq I] :
    CompactSpace (Matrix.unitaryGroup I ℂ) := by
  apply isCompact_iff_compactSpace.mp
  apply Metric.isCompact_of_isClosed_isBounded
  · exact isClosed_unitary (R := Matrix I I ℂ)
  · apply (Metric.isBounded_closedBall (x := (0 : Matrix I I ℂ)) (r := 1)).subset
    intro U hU
    simp only [Metric.mem_closedBall, dist_zero_right]
    rw [Matrix.norm_le_iff (by norm_num : (0 : ℝ) ≤ 1)]
    exact entry_norm_bound_of_unitary hU

noncomputable local instance wf1404UnitaryMeasurableSpace (I : Type*) [Fintype I] [DecidableEq I] :
    MeasurableSpace (Matrix.unitaryGroup I ℂ) :=
  borel _

local instance wf1404UnitaryBorelSpace (I : Type*) [Fintype I] [DecidableEq I] :
    BorelSpace (Matrix.unitaryGroup I ℂ) :=
  ⟨rfl⟩

private def wf1404LiteralMoment {I : Type*} (U : Matrix I I ℂ) :
    Matrix ((I × I) × (I × I)) ((I × I) × (I × I)) ℂ :=
  Matrix.kronecker (Matrix.kronecker (U.map star) (U.map star))
    (Matrix.kronecker U U)

private noncomputable def wf1404HaarAverage (I : Type*) [Fintype I] [DecidableEq I] :
    Matrix ((I × I) × (I × I)) ((I × I) × (I × I)) ℂ :=
  fun r c => ∫ U : Matrix.unitaryGroup I ℂ,
    wf1404LiteralMoment U.val r c
      ∂(Measure.haarMeasure (⊤ : PositiveCompacts (Matrix.unitaryGroup I ℂ)))

/-- Exact agreement of the uniform second moment with the Haar second moment. -/
private noncomputable def wf1404IsUnitaryTwoDesign {d : ℕ}
    (G : Subgroup (Matrix.unitaryGroup (Fin d) ℂ)) [Fintype G] : Prop :=
  (Fintype.card G : ℂ)⁻¹ • (∑ g : G, wf1404LiteralMoment g.val.val) =
    wf1404HaarAverage (Fin d)

private abbrev WF1404CompletelyPositiveMap (d : ℕ) :=
  CompletelyPositiveMap (CStarMatrix (Fin d) (Fin d) ℂ) (CStarMatrix (Fin d) (Fin d) ℂ)

private noncomputable def wf1404Action {d : ℕ} (Λ : WF1404CompletelyPositiveMap d)
    (X : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  CStarMatrix.ofMatrix.symm (Λ (CStarMatrix.ofMatrix X))

private noncomputable def wf1404ConjugatedEntry {d : ℕ} (Λ : WF1404CompletelyPositiveMap d)
    (U : Matrix.unitaryGroup (Fin d) ℂ) (r c : Fin d × Fin d) : ℂ :=
  (U.val * wf1404Action Λ (U.val.conjTranspose * Matrix.single c.1 c.2 1 * U.val) *
    U.val.conjTranspose) r.1 r.2

/-- Each summand uses the same group element in all tensor factors. -/
private noncomputable def wf1404TwirledTensorPower {d : ℕ} (Λ : WF1404CompletelyPositiveMap d)
    (G : Subgroup (Matrix.unitaryGroup (Fin d) ℂ)) [Fintype G] (n : ℕ) :
    Matrix (Fin n → Fin d × Fin d) (Fin n → Fin d × Fin d) ℂ :=
  fun r c => (Fintype.card G : ℂ)⁻¹ *
    ∑ g : G, ∏ k : Fin n, wf1404ConjugatedEntry Λ g.val (r k) (c k)

private noncomputable def wf1404IsNContractive {d : ℕ} (Λ : WF1404CompletelyPositiveMap d)
    (G : Subgroup (Matrix.unitaryGroup (Fin d) ℂ)) [Fintype G] (n : ℕ) : Prop := by
  classical
  exact (((wf1404TwirledTensorPower Λ G n).charpoly.roots).filter
    (fun z : ℂ => ‖z‖ = 1)).card ≤ 1

/-- Wallman–Flammia's conjecture for finite exact unitary 2-design subgroups. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 2 ≤ d →
    ∀ (Λ : WF1404CompletelyPositiveMap d)
      (G : Subgroup (Matrix.unitaryGroup (Fin d) ℂ)) [Fintype G],
      (∀ ρ : CStarMatrix (Fin d) (Fin d) ℂ, Matrix.trace (Λ ρ) = Matrix.trace ρ) →
      wf1404IsUnitaryTwoDesign G →
      (¬ ∃ U : Matrix.unitaryGroup (Fin d) ℂ,
        ∀ X : Matrix (Fin d) (Fin d) ℂ,
          wf1404Action Λ X = U.val * X * U.val.conjTranspose) →
      wf1404IsNContractive Λ G 2
