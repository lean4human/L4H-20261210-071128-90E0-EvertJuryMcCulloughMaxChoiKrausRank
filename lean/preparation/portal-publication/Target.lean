import Mathlib

-- Definitions follow the TrureTuring formalization of arXiv:2607.13251v1, Question 1.
open scoped BigOperators ComplexOrder

abbrev ejmMatrix (n : ℕ) := Matrix (Fin n) (Fin n) ℂ

abbrev ejmMatrixProduct (n m : ℕ) := ejmMatrix n →ₗ[ℂ] ejmMatrix n →ₗ[ℂ] ejmMatrix m

def ejmBlock {n ell : ℕ} (A : Matrix (Fin ell × Fin n) (Fin ell × Fin n) ℂ)
    (i j : Fin ell) : ejmMatrix n :=
  fun a b => A (i, a) (j, b)

def ejmJointAmplification {n m ell : ℕ} (Phi : ejmMatrixProduct n m)
    (A B : Matrix (Fin ell × Fin n) (Fin ell × Fin n) ℂ) :
    Matrix ((Fin ell × Fin ell) × Fin m) ((Fin ell × Fin ell) × Fin m) ℂ :=
  fun x y => Phi (ejmBlock A x.1.1 y.1.1) (ejmBlock B x.1.2 y.1.2) x.2 y.2

def ejmIsJointlyCompletelyPositive {n m : ℕ} (Phi : ejmMatrixProduct n m) : Prop :=
  ∀ ell : ℕ, 1 ≤ ell →
    ∀ A B : Matrix (Fin ell × Fin n) (Fin ell × Fin n) ℂ,
      A.PosSemidef → B.PosSemidef → (ejmJointAmplification Phi A B).PosSemidef

def ejmHasKrausRepresentation {n m : ℕ} (Phi : ejmMatrixProduct n m) (N : ℕ) : Prop :=
  ∃ V : Fin N → Matrix (Fin n × Fin n) (Fin m) ℂ,
    ∀ A B : ejmMatrix n,
      Phi A B = ∑ k : Fin N,
        (V k).conjTranspose * (Matrix.kronecker A B) * V k

noncomputable def ejmChoiKrausRank {n m : ℕ} (Phi : ejmMatrixProduct n m) : ℕ∞ :=
  sInf {r : ℕ∞ | ∃ N : ℕ, r = (N : ℕ∞) ∧ ejmHasKrausRepresentation Phi N}

def ejmIsLeftUnit {n : ℕ} (Phi : ejmMatrixProduct n n) (L : ejmMatrix n) : Prop :=
  ∀ Y : ejmMatrix n, Phi L Y = Y

def ejmIsRightUnit {n : ℕ} (Phi : ejmMatrixProduct n n) (R : ejmMatrix n) : Prop :=
  ∀ X : ejmMatrix n, Phi X R = X

def ejmIsUnit {n : ℕ} (Phi : ejmMatrixProduct n n) (T : ejmMatrix n) : Prop :=
  ejmIsLeftUnit Phi T ∧ ejmIsRightUnit Phi T

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ((∀ Phi : ejmMatrixProduct n n, ejmIsJointlyCompletelyPositive Phi →
        (∃ L : ejmMatrix n, ejmIsLeftUnit Phi L) →
        ejmChoiKrausRank Phi ≤ ((n ^ 3 : ℕ) : ℕ∞)) ∧
      (∃ Phi : ejmMatrixProduct n n, ejmIsJointlyCompletelyPositive Phi ∧
        (∃ L : ejmMatrix n, ejmIsLeftUnit Phi L) ∧
        ejmChoiKrausRank Phi = ((n ^ 3 : ℕ) : ℕ∞))) ∧
    ((∀ Phi : ejmMatrixProduct n n, ejmIsJointlyCompletelyPositive Phi →
        (∃ T : ejmMatrix n, ejmIsUnit Phi T) →
        ejmChoiKrausRank Phi ≤ ((n ^ 3 : ℕ) : ℕ∞)) ∧
      (∃ Phi : ejmMatrixProduct n n, ejmIsJointlyCompletelyPositive Phi ∧
        (∃ T : ejmMatrix n, ejmIsUnit Phi T) ∧
        ejmChoiKrausRank Phi = ((n ^ 3 : ℕ) : ℕ∞)))
