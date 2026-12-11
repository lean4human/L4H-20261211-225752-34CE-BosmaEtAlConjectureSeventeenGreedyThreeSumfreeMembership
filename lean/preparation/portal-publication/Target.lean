import Mathlib

def wishpool_target_prop : Prop :=
  let forbidden (s : List Nat) (n : Nat) : Bool :=
    s.any fun x => s.any fun y => s.any fun w => decide (x < y ∧ y < w ∧ x + y + w = n)
  let greedyPrefix (g d : Nat) : Nat → List Nat :=
    Nat.rec [g + d, g, 1] fun _ s =>
      have nextExists : ∃ n : Nat, s.headD 0 < n ∧ forbidden s n = false := by
        refine ⟨3 * s.sum + s.headD 0 + 1, by omega, ?_⟩
        rw [Bool.eq_false_iff]
        intro h
        have forbidden_iff (n : Nat) :
            forbidden s n = true ↔
              ∃ x ∈ s, ∃ y ∈ s, ∃ w ∈ s, x < y ∧ y < w ∧ x + y + w = n := by
          simp [forbidden, List.any_eq_true]
        obtain ⟨x, hx, y, hy, w, hw, _, _, hsum⟩ := (forbidden_iff _).mp h
        have hx_le := List.le_sum_of_mem hx
        have hy_le := List.le_sum_of_mem hy
        have hw_le := List.le_sum_of_mem hw
        omega
      Nat.find nextExists :: s
  ∀ d g : Nat, 2 ≤ d → d + 1 ≤ g → ∀ z : Nat,
    (∃ n : Nat, z ∈ greedyPrefix g d n) ↔
      z = 1 ∨ z = g ∨ z = 2 * g + d - 1 ∨ z = 2 * g + d ∨
        (g + d ≤ z ∧ g + d - 2 ≤ z % (5 * g + 2 * d) ∧
          z % (5 * g + 2 * d) ≤ 2 * g + d - 2)
