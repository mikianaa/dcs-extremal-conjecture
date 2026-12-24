import FinitenessDCS.DCSystem

/-!
# The corrected extremal DCS conjecture

We reuse the existing definitions and divisibility result rather than adding
an assumption. The nontrivial condition excludes a partition consisting only
of progressions of the largest modulus. The target is a proposition, not a
proved theorem.
-/

namespace ExtremalDCS

open DCS

/-- A normalized DCS with explicitly specified largest modulus and multiplicity.
The pairwise-distinct condition concerns the proper moduli only. -/
structure NormalizedAt (D : DCSystem) (m n : ℕ) : Prop where
  two_le : 2 ≤ m
  min_modulus : ∀ ap ∈ D.progs, 3 ≤ ap.modulus
  top_bound : ∀ ap ∈ D.progs, ap.modulus ≤ n
  top_count : (D.progs.filter (fun ap => ap.modulus = n)).card = m
  proper_distinct : ∀ ap₁ ∈ D.progs, ∀ ap₂ ∈ D.progs,
    ap₁.modulus < n → ap₁.modulus = ap₂.modulus → ap₁ = ap₂
  nontrivial : ∃ ap ∈ D.progs, ap.modulus < n

/-- Realizability of the given multiplicity and maximum. -/
def Attainable (m n : ℕ) : Prop :=
  ∃ D : DCSystem, NormalizedAt D m n

/-- A natural number whose prime factors lie in {2,3}. -/
def Supported23 (n : ℕ) : Prop :=
  ∃ a b : ℕ, n = 2 ^ a * 3 ^ b

/-- Corrected extremal conjecture, restricted to admissible multiplicities.
This definition is deliberately not a theorem: the proof is under development. -/
def ExtremalClaim : Prop :=
  ∀ m : ℕ, (∃ n : ℕ, Attainable m n) →
    ∃ n : ℕ, Attainable m n ∧ Supported23 n ∧
      ∀ k : ℕ, Attainable m k → k ≤ n

theorem NormalizedAt.toBasicas {D : DCSystem} {m n : ℕ}
    (h : NormalizedAt D m n) : D.Basicas m :=
  ⟨h.two_le, h.min_modulus, n, h.top_bound, h.top_count, h.proper_distinct⟩

/-- All moduli divide the top modulus, using the existing roots-of-unity proof. -/
theorem NormalizedAt.modulus_dvd_top {D : DCSystem} {m n : ℕ}
    (h : NormalizedAt D m n) :
    ∀ ap ∈ D.progs, ap.modulus ∣ n :=
  DCS.modulus_dvd_max D h.top_bound h.proper_distinct

theorem NormalizedAt.top_ge_four {D : DCSystem} {m n : ℕ}
    (h : NormalizedAt D m n) : 4 ≤ n := by
  obtain ⟨ap, ha, hn⟩ := h.nontrivial
  have hm := h.min_modulus ap ha
  omega

theorem Attainable.two_le {m n : ℕ} (h : Attainable m n) : 2 ≤ m := by
  obtain ⟨D, hD⟩ := h
  exact hD.two_le

theorem Attainable.top_ge_four {m n : ℕ} (h : Attainable m n) : 4 ≤ n := by
  obtain ⟨D, hD⟩ := h
  exact hD.top_ge_four

end ExtremalDCS
