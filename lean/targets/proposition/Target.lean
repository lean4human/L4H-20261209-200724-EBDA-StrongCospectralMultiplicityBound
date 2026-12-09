import Mathlib

open Matrix Finset

/-- The real adjacency spectral projector at θ, given by the orthonormal eigenbasis. -/
noncomputable def StrongCospectralMultiplicityBound.projector {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (θ : ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  let hA : (G.adjMatrix ℝ).IsHermitian := isHermitian_iff_isSymm.mpr G.isSymm_adjMatrix
  ∑ i with hA.eigenvalues i = θ,
    vecMulVec ⇑(hA.eigenvectorBasis i) ⇑(hA.eigenvectorBasis i)

/-- Strong cospectrality for the ordinary adjacency matrix. -/
def StrongCospectralMultiplicityBound.stronglyCospectral {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (u v : Fin n) : Prop :=
  ∀ θ : ℝ, ∃ c : ℝ, |c| = 1 ∧
    (StrongCospectralMultiplicityBound.projector G θ).mulVec (Pi.single u 1) =
      c • (StrongCospectralMultiplicityBound.projector G θ).mulVec (Pi.single v 1)

/-- The largest dimension of a real adjacency eigenspace. -/
noncomputable def StrongCospectralMultiplicityBound.maxMultiplicity {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : ℕ :=
  sSup (Set.range fun θ : ℝ =>
    Module.finrank ℝ (Module.End.eigenspace (G.adjMatrix ℝ).mulVecLin θ))

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj], G.Connected →
    ∀ S : Finset (Fin n),
      (∀ u ∈ S, ∀ v ∈ S, StrongCospectralMultiplicityBound.stronglyCospectral G u v) →
      (S.card : ℝ) ≤ (n : ℝ) / (StrongCospectralMultiplicityBound.maxMultiplicity G : ℝ)
