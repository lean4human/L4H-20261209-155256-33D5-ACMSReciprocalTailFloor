-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Recurrence.LinearRows.ACMSReciprocalTailFloor

private theorem acmsReciprocalTailFloorU_eq (s t : ℤ) (n : ℕ) :
    ACMSReciprocalTailFloor.U s t n = D5.S1.Recurrence.LinearRows.ACMSReciprocalTailFloor.U s t n := by
  have twoTerms : ∀ j : ℕ,
      ACMSReciprocalTailFloor.U s t j = D5.S1.Recurrence.LinearRows.ACMSReciprocalTailFloor.U s t j ∧
      ACMSReciprocalTailFloor.U s t (j + 1) = D5.S1.Recurrence.LinearRows.ACMSReciprocalTailFloor.U s t (j + 1) := by
    intro j
    induction j with
    | zero => exact ⟨rfl, rfl⟩
    | succ j ih =>
        refine ⟨ih.2, ?_⟩
        change ACMSReciprocalTailFloor.U s t (j + 2) = D5.S1.Recurrence.LinearRows.ACMSReciprocalTailFloor.U s t (j + 2)
        simp only [ACMSReciprocalTailFloor.U, D5.S1.Recurrence.LinearRows.ACMSReciprocalTailFloor.U, ih.1, ih.2]
  exact (twoTerms n).1

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, D5.S1.Recurrence.LinearRows.ACMSReciprocalTailFloor.claim, acmsReciprocalTailFloorU_eq] using
    D5.S1.Recurrence.LinearRows.ACMSReciprocalTailFloor.result
