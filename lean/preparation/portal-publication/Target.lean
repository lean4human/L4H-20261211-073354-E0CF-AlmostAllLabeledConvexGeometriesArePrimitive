import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    Filter.Tendsto
      (fun k : ℕ =>
        let n := k + 1
        let Ground := Fin n
        let allFamilies : Finset (Finset (Finset Ground)) :=
          (Finset.univ : Finset Ground).powerset.powerset
        let isConvexGeometry (family : Finset (Finset Ground)) : Prop :=
          ∅ ∈ family ∧
            (∀ A B : Finset Ground, A ∈ family → B ∈ family → A ∩ B ∈ family) ∧
            (∀ A : Finset Ground, A ∈ family → A ≠ Finset.univ →
              ∃ x : Ground, x ∉ A ∧ insert x A ∈ family)
        let isPrimitive (family : Finset (Finset Ground)) : Prop :=
          ¬ ∃ S : Finset Ground, 1 < S.card ∧ S.card < n ∧
            (∀ G : Finset Ground, G ∈ family → G ∩ S ≠ S → G \ S ∈ family) ∧
            (∀ G H : Finset Ground, G ∈ family → H ∈ family →
              G ∩ S ≠ ∅ → G \ S ∈ family → (G \ S) ∪ (H ∩ S) ∈ family)
        let geometries := allFamilies.filter isConvexGeometry
        let primitiveGeometries := geometries.filter isPrimitive
        (primitiveGeometries.card : ℝ) / (geometries.card : ℝ))
      Filter.atTop
      (nhds (1 : ℝ))
