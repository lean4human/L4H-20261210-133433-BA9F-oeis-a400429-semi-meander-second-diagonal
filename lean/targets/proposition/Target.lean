import Mathlib

/-- Noncrossing upper arches on the ordered vertices. -/
structure HoganA400429.UpperMatching (n : ℕ) where
  mate : Fin (2 * n) → Fin (2 * n)
  mate_mate : ∀ x, mate (mate x) = x
  mate_ne : ∀ x, mate x ≠ x
  noncrossing : ∀ a b : Fin (2 * n), a.val < b.val →
    b.val < (mate a).val → (mate a).val < (mate b).val → False

/-- Count upper arches that cross the midpoint by their left vertices. -/
def HoganA400429.UpperMatching.winding {n : ℕ} (M : HoganA400429.UpperMatching n) : ℕ :=
  (Finset.univ.filter fun x : Fin n =>
    n ≤ (M.mate ⟨x.val, by have := x.isLt; omega⟩).val).card

/-- All vertices are connected by upper arches and lower rainbow arches. -/
def HoganA400429.UpperMatching.oneLoop {n : ℕ} (M : HoganA400429.UpperMatching n) : Prop :=
  ∀ x y : Fin (2 * n),
    Relation.ReflTransGen (fun x y => M.mate x = y ∨ x.rev = y) x y

/-- The exact second diagonal of OEIS A400429. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n →
    Nat.card {M : {M : HoganA400429.UpperMatching n // M.winding = n - 4} // M.1.oneLoop} =
      (n ^ 2 + 2 * n + n % 2 - 20) / 2
