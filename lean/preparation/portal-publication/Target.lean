import Mathlib

def wishpool_target_prop : Prop :=
  let ambient : Ordinal.{0} := Ordinal.omega 3
  let colorZeroType : Ordinal.{0} := Ordinal.omega 2 + Ordinal.omega 1
  let colorOneType : Ordinal.{0} := Ordinal.omega 2 + Ordinal.omega0
  let IncreasingPair := { p : ambient.ToType × ambient.ToType // p.1 < p.2 }
  (∀ i : Ordinal.{0},
    (2 : Cardinal.{0}) ^ Cardinal.aleph i = Cardinal.aleph (Order.succ i)) →
  ∀ coloring : IncreasingPair → Bool,
    let hasCopy := fun (orderType : Ordinal.{0}) (color : Bool) =>
      ∃ embedding : orderType.ToType ↪o ambient.ToType,
        ∀ a b : orderType.ToType, ∀ h : a < b,
          coloring ⟨(embedding a, embedding b), embedding.strictMono h⟩ = color
    hasCopy colorZeroType false ∨ hasCopy colorOneType true
