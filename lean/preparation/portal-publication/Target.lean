import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.QuadraticDiscriminant

def MartinezMirrorGamblersRuinTarget.IsWinProbability (p : ℝ) (N : ℕ) (f : ℕ → ℝ) : Prop :=
  f 0 = 0 ∧ f N = 1 ∧ ∀ x, 0 < x → x < N →
    f x = (1 - p) / 2 * f (x - 1) + p * f (x + 1) + (1 - p) / 2 * f (N - x)

noncomputable def MartinezMirrorGamblersRuinTarget.limitValue (p : ℝ) : ℝ :=
  (Real.sqrt ((p + 1) * (1 - 3 * p + 4 * p ^ 2)) - (1 - 2 * p) * (p + 1)) / (2 * p * (p + 1))

def wishpool_target_prop : Prop :=
  ∀ p : ℝ, 0 < p → p < 1 → ∀ f : ℕ → ℕ → ℝ,
    (∀ N, 2 ≤ N → MartinezMirrorGamblersRuinTarget.IsWinProbability p N (f N)) →
    Filter.Tendsto (fun N => f N 1) Filter.atTop (nhds (MartinezMirrorGamblersRuinTarget.limitValue p))
