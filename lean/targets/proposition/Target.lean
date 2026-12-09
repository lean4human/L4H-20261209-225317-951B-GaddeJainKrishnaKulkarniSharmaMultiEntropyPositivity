import Mathlib

open scoped BigOperators

/-- Translate the coordinate belonging to party c whenever it exists. -/
def MultiEntropyPositivity.shift (n q : ℕ) (c : Fin q)
    (r : Fin (q - 1) → ZMod n) : Fin (q - 1) → ZMod n :=
  fun i => if (i : ℕ) = (c : ℕ) then r i + 1 else r i

/-- The replica contraction for the permutations of Eq. (1.10). -/
noncomputable def MultiEntropyPositivity.E (n q : ℕ) [NeZero n]
    {L : Fin q → Type*} [∀ a, Fintype (L a)]
    (ψ : ((a : Fin q) → L a) → ℂ) : ℂ :=
  ∑ x : (Fin (q - 1) → ZMod n) → ((a : Fin q) → L a),
    ∏ r : Fin (q - 1) → ZMod n, star (ψ (x r)) *
      ψ (fun a => x (MultiEntropyPositivity.shift n q a r) a)

/-- The pure-state amplitudes have unit squared norm. -/
def MultiEntropyPositivity.IsUnitState {q : ℕ} {L : Fin q → Type*}
    [∀ a, Fintype (L a)] (ψ : ((a : Fin q) → L a) → ℂ) : Prop :=
  ∑ x, Complex.normSq (ψ x) = 1

/-- The general positivity assertion posed in §7. -/
def wishpool_target_prop : Prop :=
  ∀ (n q : ℕ) [NeZero n], 2 ≤ n → 2 ≤ q →
    ∀ (L : Fin q → Type) [∀ a, Fintype (L a)] (ψ : ((a : Fin q) → L a) → ℂ),
      MultiEntropyPositivity.IsUnitState ψ →
        0 < (MultiEntropyPositivity.E n q ψ).re ∧ (MultiEntropyPositivity.E n q ψ).im = 0
