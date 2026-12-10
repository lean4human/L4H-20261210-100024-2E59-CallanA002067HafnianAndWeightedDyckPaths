import Mathlib

open scoped BigOperators

def CallanA002067.IsSourceSequence (a : ℕ → ℕ) : Prop :=
  a 0 = 1 ∧ ∀ n : ℕ,
    a (n + 1) = ∑ k ∈ Finset.range (n + 1),
      Nat.choose (2 * (n + 1)) (2 * k) * a k * a (n - k)

noncomputable def CallanA002067.hafnian (n : ℕ) : ℕ := by
  classical
  exact ∑ M : (⊤ : SimpleGraph (Fin (2 * n))).Subgraph,
    if M.IsPerfectMatching then
      ∏ i : Fin (2 * n), ∏ j : Fin (2 * n),
        if i < j ∧ M.Adj i j then i.val + 1 else 1
    else 0

def CallanA002067.prefixHeight (p : DyckWord) (j : ℕ) : ℕ :=
  ((p.toList.take j).count DyckStep.U) - ((p.toList.take j).count DyckStep.D)

def CallanA002067.pathWeight (p : DyckWord) : ℕ :=
  ∏ j ∈ (Finset.range p.toList.length).filter
    (fun j => p.toList.getD j DyckStep.D = DyckStep.U),
      (j + 1) * CallanA002067.prefixHeight p (j + 1)

noncomputable def CallanA002067.weightedDyckSum (n : ℕ) : ℕ :=
  ∑ p : {p : DyckWord // p.semilength = n}, CallanA002067.pathWeight p.val

def wishpool_target_prop : Prop :=
  (∃ a : ℕ → ℕ, CallanA002067.IsSourceSequence a) ∧
    ∀ a : ℕ → ℕ, CallanA002067.IsSourceSequence a →
      ∀ n : ℕ, a n = CallanA002067.hafnian n ∧ a n = CallanA002067.weightedDyckSum n
