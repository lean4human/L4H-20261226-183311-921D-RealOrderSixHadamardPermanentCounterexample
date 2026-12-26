import Mathlib.Analysis.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Permanent

open scoped BigOperators

/-- Lavi, Hexagon 2612.07578v2, §5, first Bapat–Sunder question. -/
def wishpool_target_prop : Prop :=
  ∃ A B : Matrix (Fin 6) (Fin 6) ℝ,
    A.PosSemidef ∧ B.PosSemidef ∧
    (Matrix.of (fun i j => A i j * B i j)).permanent >
      A.permanent * ∏ i, B i i
