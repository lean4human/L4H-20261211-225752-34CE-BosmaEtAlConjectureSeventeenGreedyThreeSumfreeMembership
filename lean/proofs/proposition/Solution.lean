-- trureturing-ref: 6249a973776f791ad37508d19405cdb8bb8b7b9a
import Target
import D5.S1.Words.Sumfree.GreedyThreeSumfreeTwoParameter

theorem wishpool_solution : wishpool_target_prop :=
  fun (d g : Nat) (hd : 2 ≤ d) (hg : d + 1 ≤ g) (z : Nat) =>
    D5.S1.Words.Sumfree.GreedyThreeSumfreeTwoParameter.conjecture17 (d := d) (g := g) hd hg z
