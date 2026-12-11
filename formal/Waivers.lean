/-! The two portfolios differ in the contents of one person's promise.
    No assumptions about actual moral norms enter these model calculations. -/

namespace Contradiction.Waivers

section General

variable {Other : Type} (leadReleased leadServed : Prop)
variable (released served : Other → Prop)

/-- Each promise has been released by its holder or has been performed. -/
def ordinary : Prop :=
  (leadReleased ∨ leadServed) ∧ ∀ i, released i ∨ served i

/-- The lead holder was also promised service to at least one other person. -/
def withRider : Prop :=
  ordinary leadReleased leadServed released served ∧ (leadReleased ∨ ∃ i, served i)

/-- A complete description of where the two compliance tables disagree. -/
theorem exactDifference :
    (ordinary leadReleased leadServed released served ∧
      ¬ withRider leadReleased leadServed released served) ↔
    (¬ leadReleased ∧ leadServed ∧ (∀ i, released i) ∧ (∀ i, ¬ served i)) := by
  constructor
  · rintro ⟨base, failure⟩
    have stillBound : ¬ leadReleased := fun h => failure ⟨base, Or.inl h⟩
    have nobodyElse : ∀ i, ¬ served i :=
      fun i hi => failure ⟨base, Or.inr ⟨i, hi⟩⟩
    exact ⟨stillBound, base.1.resolve_left stillBound,
      fun i => (base.2 i).resolve_right (nobodyElse i), nobodyElse⟩
  · rintro ⟨stillBound, delivered, allReleased, nobodyElse⟩
    refine ⟨⟨Or.inr delivered, fun i => Or.inl (allReleased i)⟩, ?_⟩
    rintro ⟨_, h | ⟨i, hi⟩⟩
    · exact stillBound h
    · exact nobodyElse i hi

end General

section Reconstruction

variable {Holder : Type} [DecidableEq Holder]

/-- Satisfaction of each named promise depends on the plan. Releasing other
    holders does not change that promise's contents. The plan is held fixed. -/
def meetsAll (released satisfied : Holder → Prop) : Prop :=
  ∀ i, released i ∨ satisfied i

/-- Release everybody *except* one holder to read that holder's condition. -/
theorem lastHolder (i : Holder) (satisfied : Holder → Prop) :
    meetsAll (fun j => j ≠ i) satisfied ↔ satisfied i := by
  constructor
  · intro h
    exact (h i).resolve_left (fun hne => hne rfl)
  · intro hi j
    by_cases h : j = i
    · exact Or.inr (h ▸ hi)
    · exact Or.inl h

/-- The one-holder-remaining experiments recover every joint answer. -/
theorem reconstruct (released satisfied : Holder → Prop) :
    meetsAll released satisfied ↔
      ∀ i, released i ∨ meetsAll (fun j => j ≠ i) satisfied := by
  constructor
  · intro h i
    exact (h i).imp_right (lastHolder i satisfied).mpr
  · intro h i
    exact (h i).imp_right (lastHolder i satisfied).mp

end Reconstruction

/-- Used for both release sets and service plans in the three-person case. -/
structure Mask where
  ada : Bool
  ben : Bool
  cy : Bool
  deriving DecidableEq

abbrev Rule := Mask → Mask → Bool

def passes (rider : Bool) (w d : Mask) : Bool :=
  (w.ada || d.ada) && (w.ben || d.ben) && (w.cy || d.cy) &&
    (!rider || w.cy || d.ada || d.ben)

def zeroOrOne (w : Mask) : Bool :=
  !((w.ada && w.ben) || (w.ada && w.cy) || (w.ben && w.cy))

def sameIndividualAnswers (left right : Rule) : Prop :=
  ∀ w d, zeroOrOne w = true → left w d = right w d

theorem sameIndividual : sameIndividualAnswers (passes false) (passes true) := by
  intro ⟨a, b, c⟩ ⟨x, y, z⟩
  cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> cases z <;> decide

def twoReleases : Mask := ⟨true, true, false⟩
def serveCyOnly : Mask := ⟨false, false, true⟩

theorem jointAnswer :
    passes false twoReleases serveCyOnly = true ∧
    passes true twoReleases serveCyOnly = false := by decide

/-- Even on these two portfolios, no prediction can both depend only on the
    individual answers and correctly decide the specified two-release case. -/
theorem noPredictor (predict : Rule → Bool)
    (dependsOnIndividualAnswers : ∀ left right, sameIndividualAnswers left right →
      predict left = predict right)
    (accurateHere : ∀ rider, predict (passes rider) = passes rider twoReleases serveCyOnly) :
    False := by
  have eq := dependsOnIndividualAnswers _ _ sameIndividual
  rw [accurateHere false, accurateHere true, jointAnswer.1, jointAnswer.2] at eq
  cases eq

end Contradiction.Waivers
