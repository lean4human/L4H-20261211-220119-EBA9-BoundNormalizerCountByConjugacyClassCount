import Mathlib

def wishpool_target_prop : Prop :=
  ∃ bound : ℕ → ℕ,
    ∀ (G : Type) [Group G],
      (∀ H : Subgroup G, H ≠ ⊤ → H < Subgroup.normalizer (H : Set G)) →
      let Normalizers := {N : Subgroup G //
        ∃ H : Subgroup G, Subgroup.normalizer (H : Set G) = N}
      let NormalizerClasses := Quot (fun A B : Normalizers =>
        ∃ g : G, ∀ x : G, x ∈ A.1 ↔ g * x * g⁻¹ ∈ B.1)
      Finite NormalizerClasses →
      Cardinal.mk Normalizers ≤ (bound (Nat.card NormalizerClasses) : Cardinal)
