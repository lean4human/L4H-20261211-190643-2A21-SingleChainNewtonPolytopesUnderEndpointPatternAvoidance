import Mathlib

def wishpool_target_prop : Prop :=
  let entry := fun (v : List Nat) (i : Nat) => v.getD i 0
  let swap := fun (v : List Nat) (p : Nat × Nat) =>
    (v.set p.1 (entry v p.2)).set p.2 (entry v p.1)
  let isCover := fun (v : List Nat) (p : Nat × Nat) =>
    p.1 < p.2 ∧ p.2 < v.length ∧ entry v p.1 < entry v p.2 ∧
      ∀ k : Nat, p.1 < k → k < p.2 →
        ¬ (entry v p.1 < entry v k ∧ entry v k < entry v p.2)
  let isChain := fun (u w : List Nat) (steps : List (Nat × Nat)) =>
    steps.foldl swap u = w ∧
      ∀ k : Nat, k < steps.length →
        isCover ((steps.take k).foldl swap u) (steps.getD k (0, 0))
  let avoids1324 := fun (v : List Nat) =>
    ¬ ∃ a b c d : Nat, a < b ∧ b < c ∧ c < d ∧ d < v.length ∧
      entry v a < entry v c ∧ entry v c < entry v b ∧ entry v b < entry v d
  let avoids4231 := fun (v : List Nat) =>
    ¬ ∃ a b c d : Nat, a < b ∧ b < c ∧ c < d ∧ d < v.length ∧
      entry v d < entry v b ∧ entry v b < entry v c ∧ entry v c < entry v a
  let windowCount := fun (steps : List (Nat × Nat)) (i j : Nat) =>
    (steps.filter fun p => decide (i ≤ p.1 ∧ p.2 ≤ j)).length
  ∀ (n : Nat) (u w : List Nat),
    u.Perm (List.range' 1 n) →
    w.Perm (List.range' 1 n) →
    (∃ steps : List (Nat × Nat), isChain u w steps) →
    avoids1324 u →
    avoids4231 w →
    ∃ steps : List (Nat × Nat), isChain u w steps ∧
      ∀ other : List (Nat × Nat), isChain u w other →
        ∀ i j : Nat, i < j → j < n → windowCount steps i j ≤ windowCount other i j
