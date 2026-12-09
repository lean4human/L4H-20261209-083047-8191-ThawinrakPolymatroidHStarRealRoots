import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.SetTheory.Cardinal.NatCard

open scoped BigOperators

/-- An integral polymatroid rank function is normalized, monotone, and submodular. -/
def thawinrakIsPolymatroidRank {n : ℕ} (r : Finset (Fin n) → ℕ) : Prop :=
  r ∅ = 0 ∧
    (∀ A B : Finset (Fin n), A ⊆ B → r A ≤ r B) ∧
    (∀ A B : Finset (Fin n), r (A ∪ B) + r (A ∩ B) ≤ r A + r B)

/-- The affine dimension of the rank-inequality polytope is the number of
coordinates with positive singleton rank. Zero singleton rank forces a zero
coordinate, and the other coordinate unit vectors are feasible by monotonicity. -/
def thawinrakPolymatroidDimension {n : ℕ} (r : Finset (Fin n) → ℕ) : ℕ :=
  (Finset.univ.filter fun i => 0 < r {i}).card

/-- The lattice-point count in the `m`-th dilate. The singleton inequalities
bound every coordinate and force the single point zero when `m = 0`. -/
noncomputable def thawinrakPolymatroidEhrhartCount {n : ℕ}
    (r : Finset (Fin n) → ℕ) (m : ℕ) : ℕ :=
  Nat.card {x : Fin n → ℕ //
    ∀ A : Finset (Fin n), (∑ i ∈ A, x i) ≤ m * r A}

/-- Multiply the lattice-point series by `(1 - t)^(d + 1)` and take the
coefficients through the affine dimension `d`, as in the Ehrhart numerator. -/
noncomputable def thawinrakPolymatroidHStar {n : ℕ}
    (r : Finset (Fin n) → ℕ) : Polynomial ℤ :=
  let d := thawinrakPolymatroidDimension r
  ∑ k ∈ Finset.range (d + 1), Polynomial.monomial k
    (∑ j ∈ Finset.range (k + 1),
      (-1 : ℤ) ^ j * ((d + 1).choose j : ℤ) *
        (thawinrakPolymatroidEhrhartCount r (k - j) : ℤ))

/-- Thawinrak, arXiv:2612.13314v1, Conjecture 6.3 (p. 24). -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (r : Finset (Fin n) → ℕ), thawinrakIsPolymatroidRank r →
    ∀ z : ℂ, (thawinrakPolymatroidHStar r).eval₂ (Int.castRingHom ℂ) z = 0 → z.im = 0
