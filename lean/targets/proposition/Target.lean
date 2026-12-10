import Mathlib

open Matrix
open scoped ComplexOrder

noncomputable def MaityFuruichiDuttaTsallis.lnr (r x : ℝ) : ℝ :=
  (x ^ r - 1) / r

noncomputable def MaityFuruichiDuttaTsallis.B1 {n : ℕ} (α r z : ℝ)
    (ρ σ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  1 / (α - 1) * MaityFuruichiDuttaTsallis.lnr r
    (Matrix.trace (cfc (fun x : ℝ => x ^ z)
      (cfc (fun x : ℝ => x ^ ((1 - α) / (2 * z))) σ * cfc (fun x : ℝ => x ^ (α / z)) ρ *
        cfc (fun x : ℝ => x ^ ((1 - α) / (2 * z))) σ))).re

noncomputable def MaityFuruichiDuttaTsallis.B2 {n : ℕ} (α q : ℝ)
    (ρ σ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  -(Matrix.trace (ρ * cfc (fun x : ℝ => MaityFuruichiDuttaTsallis.lnr (1 - α) x)
    (cfc (fun x : ℝ => x ^ (1 / q))
      (cfc (fun x : ℝ => x ^ (-(q / 2))) ρ * cfc (fun x : ℝ => x ^ q) σ *
        cfc (fun x : ℝ => x ^ (-(q / 2))) ρ)))).re

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∀ ρ σ : Matrix (Fin n) (Fin n) ℂ,
    ρ.PosDef → ρ.trace = 1 → σ.PosDef → σ.trace = 1 → ρ * σ ≠ σ * ρ →
    ∀ α r z q : ℝ, 0 ≤ α → α < 1 → r ≠ 0 → 0 < z → 1 - α < q →
      MaityFuruichiDuttaTsallis.B1 α r z ρ σ ≤ MaityFuruichiDuttaTsallis.B2 α q ρ σ
