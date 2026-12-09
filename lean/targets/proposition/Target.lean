import Mathlib

/-- Number of allowed entries in a column of the Ferrers diagram [[2,3,4,4]]₃. -/
def JinNingXuDuanFerrersRankNine.height (j : Fin 12) : ℕ :=
  if j.val < 3 then 6 else if j.val < 6 then 9 else 12

/-- Codewords have zero entries below the top-aligned column heights. -/
def JinNingXuDuanFerrersRankNine.Supported {F : Type*} [Field F]
    (C : Submodule F (Matrix (Fin 12) (Fin 12) F)) : Prop :=
  ∀ M ∈ C, ∀ i j : Fin 12, JinNingXuDuanFerrersRankNine.height j ≤ i.val → M i j = 0

/-- Every nonzero codeword has rank at least nine. -/
def JinNingXuDuanFerrersRankNine.MinDistanceAtLeastNine {F : Type*} [Field F]
    (C : Submodule F (Matrix (Fin 12) (Fin 12) F)) : Prop :=
  ∀ M ∈ C, M ≠ 0 → 9 ≤ M.rank

/-- Jin–Ning–Xu–Duan, Problem 1, the displayed rank-nine example. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [Fintype F],
    Odd (Fintype.card F) → 3 < Fintype.card F →
      (∃ C : Submodule F (Matrix (Fin 12) (Fin 12) F),
        JinNingXuDuanFerrersRankNine.Supported C ∧ Module.finrank F C = 27 ∧
          JinNingXuDuanFerrersRankNine.MinDistanceAtLeastNine C ∧
            ∃ M ∈ C, M ≠ 0 ∧ M.rank = 9) ∧
      (∀ D : Submodule F (Matrix (Fin 12) (Fin 12) F),
        JinNingXuDuanFerrersRankNine.Supported D →
          JinNingXuDuanFerrersRankNine.MinDistanceAtLeastNine D → Module.finrank F D ≤ 27)
