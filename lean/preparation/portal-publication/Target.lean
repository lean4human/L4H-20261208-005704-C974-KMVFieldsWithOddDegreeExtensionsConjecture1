import Mathlib.FieldTheory.SeparableDegree
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

universe u

/-- The field admits a finite separable extension of odd degree greater than one. -/
def KMVConjecture1.HasOddDegreeExtension (K : Type u) [Field K] : Prop :=
  ∃ (L : Type u) (field : Field L),
    letI := field
    ∃ algebra : Algebra K L,
      letI := algebra
      FiniteDimensional K L ∧ Algebra.IsSeparable K L ∧
        Odd (Module.finrank K L) ∧ 1 < Module.finrank K L

/-- A positive-dimensional perfect evolution algebra with only the zero idempotent.
The basis witnesses the dimension and the evolution property. -/
def KMVConjecture1.HasIdempotentFreePerfectEvolutionAlgebra (K : Type u) [Field K] : Prop :=
  ∃ (n : ℕ) (V : Type u) (addGroup : AddCommGroup V),
    letI := addGroup
    ∃ module : Module K V,
      letI := module
      ∃ (b : Module.Basis (Fin n) K V) (μ : V →ₗ[K] V →ₗ[K] V),
        0 < n ∧
        (∀ x y, μ x y = μ y x) ∧
        (∀ i j, i ≠ j → μ (b i) (b j) = 0) ∧
        Submodule.span K {z | ∃ x y, μ x y = z} = ⊤ ∧
        (∀ x, μ x x = x → x = 0)

/-- Kaygorodov–Martín González–Viruel, arXiv:2610.22248v1, §2.3, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type u) [Field K],
    KMVConjecture1.HasOddDegreeExtension K →
      KMVConjecture1.HasIdempotentFreePerfectEvolutionAlgebra K
