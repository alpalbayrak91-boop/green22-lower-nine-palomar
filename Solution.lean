/-
Copyright 2026 Alp Albayrak. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Green22LowerNine

@[expose] public section

open Finset Filter

namespace Green22

/-- Green's Open Problem 22, variant `lower_nine` (google-deepmind/formal-conjectures). -/
theorem green_22.variants.lower_nine : ∀ r : ℕ, r ≠ 0 →
    ∀ N : ℕ, (∀ c : Icc 1 N → Fin r, HasMonochromaticSumProduct N r c) → 9 ≤ N := by
  intro r hr N h
  obtain ⟨x, y, hx, hy, _, hp, _⟩ := h (fun _ => ⟨0, Nat.pos_of_ne_zero hr⟩)
  exact le_trans (Nat.mul_le_mul hx hy) (Finset.mem_Icc.mp hp).2

end Green22
