-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.Abundancy.StrongPseudoperfectEulerDensity

open Filter
open scoped Topology

theorem wishpool_solution : wishpool_target_prop := by
  let upstreamCount := D5.S3.Arith.Abundancy.StrongPseudoperfectEulerDensity.eulerSPCount
  have hCount (X : ℕ) : q44StronglyPseudoperfectEulerCount X ≤ upstreamCount X := by
    classical
    apply Finset.card_le_card
    intro n hn
    obtain ⟨hnRange, hnEuler, hnPositive, _, hnDivisorSum⟩ := Finset.mem_filter.mp hn
    exact Finset.mem_filter.mpr ⟨hnRange, hnEuler, hnPositive, hnDivisorSum⟩
  have hUpper : ∀ X : ℕ, q44RelativeDensity X ≤ (upstreamCount X : ℝ) / q44EulerCount X := by
    intro X
    apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
    exact_mod_cast hCount X
  have hLimit : Tendsto (fun X : ℕ => (upstreamCount X : ℝ) / q44EulerCount X) atTop (𝓝 0) :=
    D5.S3.Arith.Abundancy.StrongPseudoperfectEulerDensity.result
  have hStrong : q44StrongRestriction :=
    squeeze_zero' (Eventually.of_forall fun X => by unfold q44RelativeDensity; positivity)
      (Eventually.of_forall hUpper) hLimit
  refine ⟨hStrong, ?_, fun hNeither => hNeither.1 hStrong⟩
  intro hWeak
  exact zero_ne_one (tendsto_nhds_unique hStrong hWeak)
