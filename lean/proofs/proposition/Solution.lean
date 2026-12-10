-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.SemiMeanderSecondDiagonal

open D5.S3.Combinatorics.SemiMeanderSecondDiagonal (UpperMatching result)

/-- The two models have the same mate map, winding, and rainbow connectivity. -/
private def secondDiagonalMatchingEquiv (n : ℕ) :
    {M : {M : HoganA400429.UpperMatching n // M.winding = n - 4} // M.1.oneLoop} ≃
      {M : {M : UpperMatching n // M.winding = n - 4} // M.1.oneLoop} where
  toFun := fun ⟨⟨⟨mate, involution, fixedPointFree, noncrossing⟩, winding⟩, oneLoop⟩ =>
    ⟨⟨⟨mate, involution, fixedPointFree, noncrossing⟩, winding⟩, oneLoop⟩
  invFun := fun ⟨⟨⟨mate, involution, fixedPointFree, noncrossing⟩, winding⟩, oneLoop⟩ =>
    ⟨⟨⟨mate, involution, fixedPointFree, noncrossing⟩, winding⟩, oneLoop⟩
  left_inv := by
    rintro ⟨⟨⟨mate, involution, fixedPointFree, noncrossing⟩, winding⟩, oneLoop⟩
    rfl
  right_inv := by
    rintro ⟨⟨⟨mate, involution, fixedPointFree, noncrossing⟩, winding⟩, oneLoop⟩
    rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  exact (Nat.card_congr (secondDiagonalMatchingEquiv n)).trans (result n hn)
