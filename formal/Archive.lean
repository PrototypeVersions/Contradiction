/-! A world records two historical bits. An observation identifies one office
    and its bit. The four observations have equal probability under the prior
    in the case note. This file counts them without probability libraries. -/

namespace Contradiction.Archive

abbrev World := Bool × Bool

inductive Office where
  | north
  | south

def bitAt : Office → World → Bool
  | .north, w => w.1
  | .south, w => w.2

def settles {Answer : Type} (q : World → Answer) (office : Office) (bit : Bool) : Prop :=
  ∀ u v, bitAt office u = bit → bitAt office v = bit → q u = q v

theorem everyOpeningAnswersSomething (office : Office) (bit : Bool) :
    ∃ q : World → Bool, q (false, false) ≠ q (true, true) ∧ settles q office bit := by
  refine ⟨bitAt office, ?_, ?_⟩
  · cases office <;> decide
  · intro u v hu hv
    exact hu.trans hv.symm

/-- The four resolution tests use the row or column compatible with the
    observation. This is extensional equality of answers, for any answer type. -/
theorem resolvesNorth {Answer : Type} (q : World → Answer) (b : Bool) :
    settles q .north b ↔ q (b, false) = q (b, true) := by
  constructor
  · intro h
    exact h _ _ rfl rfl
  · intro edge ⟨u, s⟩ ⟨v, t⟩ hu hv
    change u = b at hu
    change v = b at hv
    subst u
    subst v
    cases s <;> cases t <;> simp_all

theorem resolvesSouth {Answer : Type} (q : World → Answer) (b : Bool) :
    settles q .south b ↔ q (false, b) = q (true, b) := by
  constructor
  · intro h
    exact h _ _ rfl rfl
  · intro edge ⟨s, u⟩ ⟨t, v⟩ hu hv
    change u = b at hu
    change v = b at hv
    subst u
    subst v
    cases s <;> cases t <;> simp_all

def resolutionCount {Answer : Type} [DecidableEq Answer] (q : World → Answer) : Nat :=
  (decide (q (false, false) = q (false, true))).toNat +
  (decide (q (true, false) = q (true, true))).toNat +
  (decide (q (false, false) = q (true, false))).toNat +
  (decide (q (false, true) = q (true, true))).toNat

/-- Any three constant edges connect all four worlds. -/
private theorem threeEdges {Answer : Type} [DecidableEq Answer] (a b c d : Answer)
    (different : ¬ (a = b ∧ a = c ∧ a = d)) :
    (decide (a = b)).toNat + (decide (c = d)).toNat +
    (decide (a = c)).toNat + (decide (b = d)).toNat ≤ 2 := by
  by_cases h₁ : a = b <;> by_cases h₂ : c = d <;>
    by_cases h₃ : a = c <;> by_cases h₄ : b = d <;> simp_all

theorem halfBound {Answer : Type} [DecidableEq Answer] (q : World → Answer)
    (nonconstant : ∃ u v, q u ≠ q v) : resolutionCount q ≤ 2 := by
  apply threeEdges
  rintro ⟨ab, ac, ad⟩
  obtain ⟨⟨u, s⟩, ⟨v, t⟩, different⟩ := nonconstant
  cases u <;> cases s <;> cases v <;> cases t <;> simp_all

theorem boundAttained : resolutionCount (bitAt .north) = 2 := by decide

end Contradiction.Archive
