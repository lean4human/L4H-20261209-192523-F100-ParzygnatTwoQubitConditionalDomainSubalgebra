import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Kronecker

abbrev ParzygnatTwoQubit.LocalMatrix := Matrix (Fin 2) (Fin 2) ℂ
abbrev ParzygnatTwoQubit.JointMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

/-- A positive semidefinite two-qubit matrix of trace one. -/
def ParzygnatTwoQubit.DensityState :=
  {ν : CStarMatrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ // 0 ≤ ν ∧ Matrix.trace ν = 1}

/-- Trace out the second qubit, leaving a matrix on the first qubit. -/
noncomputable def ParzygnatTwoQubit.partialTraceRight (joint : ParzygnatTwoQubit.JointMatrix) :
    ParzygnatTwoQubit.LocalMatrix :=
  fun a c => ∑ b : Fin 2, joint (a, b) (c, b)

/-- Trace out the first qubit, leaving a matrix on the second qubit. -/
noncomputable def ParzygnatTwoQubit.partialTraceLeft (joint : ParzygnatTwoQubit.JointMatrix) :
    ParzygnatTwoQubit.LocalMatrix :=
  fun b d => ∑ a : Fin 2, joint (a, b) (a, d)

/-- The conditional domain in the second factor, from Definition 5.5. -/
noncomputable def ParzygnatTwoQubit.conditionalDomainB (ν : ParzygnatTwoQubit.JointMatrix) :
    Set ParzygnatTwoQubit.LocalMatrix :=
  {B | Commute (ParzygnatTwoQubit.partialTraceRight ν)
    (ParzygnatTwoQubit.partialTraceRight (ν * (1 ⊗ₖ B)))}

/-- The conditional domain in the first factor, from Definition 5.5. -/
noncomputable def ParzygnatTwoQubit.conditionalDomainA (ν : ParzygnatTwoQubit.JointMatrix) :
    Set ParzygnatTwoQubit.LocalMatrix :=
  {A | Commute (ParzygnatTwoQubit.partialTraceLeft ν)
    (ParzygnatTwoQubit.partialTraceLeft ((A ⊗ₖ 1) * ν))}

/-- The universal assertion from footnote 13 of arXiv:2102.01529v3. -/
def wishpool_target_prop : Prop :=
  ∀ ν : ParzygnatTwoQubit.DensityState,
    IsUnit (ParzygnatTwoQubit.partialTraceRight ν.1) →
    IsUnit (ParzygnatTwoQubit.partialTraceLeft ν.1) →
    ∃ S T : StarSubalgebra ℂ ParzygnatTwoQubit.LocalMatrix,
      (S : Set ParzygnatTwoQubit.LocalMatrix) = ParzygnatTwoQubit.conditionalDomainB ν.1 ∧
      (T : Set ParzygnatTwoQubit.LocalMatrix) = ParzygnatTwoQubit.conditionalDomainA ν.1
