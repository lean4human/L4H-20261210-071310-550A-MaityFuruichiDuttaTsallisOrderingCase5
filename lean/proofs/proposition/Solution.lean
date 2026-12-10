-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Divergence.MaityFuruichiDuttaOrderingRefutation

open D5.S3.Divergence.MaityFuruichiDuttaOrderingRefutation (rho sigma pair_states renyiRZ B2 B1_gt B2_lt)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  obtain ⟨hρ, hρ_trace, hσ, hσ_trace, h_noncommute⟩ := pair_states
  have h_le := h 2 rho sigma hρ hρ_trace hσ hσ_trace h_noncommute (1 / 2) (1 / 2) 2 1
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  change renyiRZ (1 / 2) (1 / 2) 2 rho sigma ≤ B2 (1 / 2) 1 rho sigma at h_le
  exact (not_lt_of_ge h_le) (B2_lt.trans B1_gt)
