-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.Additive.HooshmandQuestion332

open D5.S3.Arith.Additive

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk₁ hk₂
  obtain ⟨A, _, hAbove, hUncountable, hInterval, hExists, hCard⟩ :=
    HooshmandQuestion332.result k hk₁ hk₂
  refine ⟨A, ?_, hUncountable, hInterval, hExists, hCard⟩
  rintro ⟨_, ⟨bound, hBound⟩⟩
  obtain ⟨a, ha, hlt⟩ := hAbove bound
  exact (not_lt_of_ge (hBound ha)) hlt
