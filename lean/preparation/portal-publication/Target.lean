import Mathlib.Analysis.Real.Cardinality

/-- In the additive real group, a subfactor is an inclusion-maximal set
whose translates of A are pairwise disjoint. -/
def Hooshmand332.IsSubfactor (A B : Set ℝ) : Prop :=
  Function.Injective (fun p : A × B => (p.1 : ℝ) + (p.2 : ℝ)) ∧
    ∀ C : Set ℝ, B ⊆ C →
      Function.Injective (fun p : A × C => (p.1 : ℝ) + (p.2 : ℝ)) → C ⊆ B

open Cardinal Set

def wishpool_target_prop : Prop :=
  ∀ k : Cardinal, 1 ≤ k → k ≤ ℵ₀ →
    ∃ A : Set ℝ, ¬ (BddBelow A ∧ BddAbove A) ∧ ¬ A.Countable ∧
      (∃ l u : ℝ, l < u ∧ Ioo l u ⊆ A) ∧
      (∃ B : Set ℝ, Hooshmand332.IsSubfactor A B) ∧
      ∀ B : Set ℝ, Hooshmand332.IsSubfactor A B → Cardinal.mk B = k
