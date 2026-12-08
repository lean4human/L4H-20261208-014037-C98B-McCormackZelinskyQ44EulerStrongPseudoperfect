import Mathlib.Data.Finset.NatDivisors
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

open Filter
open scoped BigOperators Topology

def q44EulerForm (n : ℕ) : Prop :=
  ∃ q s m : ℕ, q.Prime ∧ q % 4 = 1 ∧ s % 4 = 1 ∧ 0 < m ∧
    Nat.Coprime q m ∧ n = q ^ s * m ^ 2

def q44StronglyPseudoperfect (n : ℕ) : Prop :=
  0 < n ∧
    (∃ S₀ : Finset ℕ, S₀ ⊆ n.properDivisors ∧ (∑ d ∈ S₀, d) = n) ∧
    (∃ S₁ : Finset ℕ, S₁ ⊆ n.divisors ∧
      (∀ d ∈ n.divisors, d ∈ S₁ ↔ n / d ∈ S₁) ∧ (∑ d ∈ S₁, d) = 2 * n)

noncomputable def q44EulerCount (X : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 X).filter q44EulerForm).card

noncomputable def q44StronglyPseudoperfectEulerCount (X : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 X).filter (fun n => q44EulerForm n ∧ q44StronglyPseudoperfect n)).card

noncomputable def q44RelativeDensity (X : ℕ) : ℝ :=
  (q44StronglyPseudoperfectEulerCount X : ℝ) / q44EulerCount X

def q44StrongRestriction : Prop :=
  Tendsto q44RelativeDensity atTop (𝓝 0)

def q44WeakRestriction : Prop :=
  Tendsto q44RelativeDensity atTop (𝓝 1)

def q44NeitherRestriction : Prop :=
  ¬ q44StrongRestriction ∧ ¬ q44WeakRestriction

def wishpool_target_prop : Prop :=
  q44StrongRestriction ∧ ¬ q44WeakRestriction ∧ ¬ q44NeitherRestriction
