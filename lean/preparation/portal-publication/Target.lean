import Mathlib

def wishpool_target_prop : Prop :=
  let Square := fun n : ℕ => Matrix (Fin n) (Fin n) ℂ
  let tensor :
      {mA mB nA nB : ℕ} →
        Matrix (Fin mA) (Fin nA) ℂ → Matrix (Fin mB) (Fin nB) ℂ →
          Matrix (Fin (mA * mB)) (Fin (nA * nB)) ℂ :=
    fun A B => Matrix.reindex finProdFinEquiv finProdFinEquiv (Matrix.kronecker A B)
  let positive := fun (n : ℕ) (A : Square n) =>
    Matrix.conjTranspose A = A ∧
      ∀ v : Fin n → ℂ, 0 ≤
        (Finset.univ.sum fun i : Fin n =>
          Finset.univ.sum fun j : Fin n => star (v i) * A i j * v j).re
  let density := fun (n : ℕ) (A : Square n) =>
    positive n A ∧ Matrix.trace A = 1
  let distribution := fun (n : ℕ) (q : Fin n → ℝ) =>
    (∀ i, 0 ≤ q i) ∧ Finset.univ.sum q = 1
  let povm := fun (n outcomes : ℕ) (M : Fin outcomes → Square n) =>
    (∀ i, positive n (M i)) ∧ Finset.univ.sum M = 1
  let separable := fun (a b : ℕ) (ρ : Square (a * b)) =>
    ∃ (count : ℕ) (q : Fin count → ℝ)
      (α : Fin count → Square a) (β : Fin count → Square b),
      distribution count q ∧
        (∀ l, density a (α l) ∧ density b (β l)) ∧
        ρ = Finset.univ.sum (fun l : Fin count => (q l : ℂ) • tensor (α l) (β l))
  let tracePreserving := fun (src dst count : ℕ)
      (K : Fin count → Matrix (Fin dst) (Fin src) ℂ) =>
    Finset.univ.sum (fun i : Fin count => Matrix.conjTranspose (K i) * K i) = 1
  let measuredInOrder := fun (d outcomes : ℕ)
      (combine : Square d → Square d → Square (d * d)) (M : Fin outcomes → Square (d * d)) =>
    ∃ (first second : ℕ) (A : Fin first → Square d)
      (B : Fin first → Fin second → Square d)
      (q : Fin first → Fin second → Fin outcomes → ℝ),
      povm d first A ∧
        (∀ i, povm d second (B i)) ∧
        (∀ i j, distribution outcomes (q i j)) ∧
        ∀ c, M c = Finset.univ.sum (fun i : Fin first =>
          Finset.univ.sum (fun j : Fin second => (q i j c : ℂ) • combine (A i) (B i j)))
  ∃ (a b : ℕ) (ρ : Square (a * b)),
    0 < a ∧ 0 < b ∧ density (a * b) ρ ∧ ¬ separable a b ρ ∧
      ∀ (d nx ny nz nc ka kb : ℕ)
        (alice : Fin nx → Fin ka → Matrix (Fin d) (Fin a) ℂ)
        (bob : Fin ny → Fin kb → Matrix (Fin d) (Fin b) ℂ)
        (M : Fin nz → Fin nc → Square (d * d)),
        0 < d → 0 < nx → 0 < ny → 0 < nz → 0 < nc →
        (∀ x, tracePreserving a d ka (alice x)) →
        (∀ y, tracePreserving b d kb (bob y)) →
        (∀ z, measuredInOrder d nc (fun A B => tensor A B) (M z) ∨
          measuredInOrder d nc (fun B A => tensor A B) (M z)) →
        ∃ (count : ℕ) (q : Fin count → ℝ)
          (α : Fin count → Fin nx → Square d)
          (β : Fin count → Fin ny → Square d)
          (N : Fin count → Fin nz → Fin nc → Square (d * d)),
          distribution count q ∧
            (∀ l x, density d (α l x)) ∧
            (∀ l y, density d (β l y)) ∧
            (∀ l z, povm (d * d) nc (N l z)) ∧
            ∀ x y z c,
              let encoded : Square (d * d) :=
                Finset.univ.sum fun i : Fin ka =>
                  Finset.univ.sum fun j : Fin kb =>
                    let K := tensor (alice x i) (bob y j)
                    K * ρ * Matrix.conjTranspose K
              (Matrix.trace (encoded * M z c)).re =
                Finset.univ.sum (fun l : Fin count =>
                  q l * (Matrix.trace (tensor (α l x) (β l y) * N l z c)).re)
