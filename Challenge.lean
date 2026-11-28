/-
Copyright 2026 Alp Albayrak. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Filter.Defs
public import Mathlib.Data.Fin.Basic

@[expose] public section

open Finset Filter

namespace Green22

/--
A colouring `c : {1, ..., N} → Fin r` has the monochromatic sum-product property if there exist
`x, y ≥ 3` such that `x + y` and `xy` are both in `{1, ..., N}` and receive the same colour.
-/
def HasMonochromaticSumProduct (N : ℕ) (r : ℕ) (coloring : Icc 1 N → Fin r) : Prop :=
  ∃ x y : ℕ, 3 ≤ x ∧ 3 ≤ y ∧
    ∃ h_sum : x + y ∈ Icc 1 N, ∃ h_prod : x * y ∈ Icc 1 N,
      coloring ⟨x + y, h_sum⟩ = coloring ⟨x * y, h_prod⟩

/-- Green's Open Problem 22, variant `lower_nine` (google-deepmind/formal-conjectures). -/
theorem green_22.variants.lower_nine : ∀ r : ℕ, r ≠ 0 →
    ∀ N : ℕ, (∀ c : Icc 1 N → Fin r, HasMonochromaticSumProduct N r c) → 9 ≤ N := by
  sorry

end Green22
