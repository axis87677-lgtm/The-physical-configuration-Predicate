import Mathlib

universe u

-- ==========================================
-- 1. DEFINE THE UNIVERSAL PHYSICALITY CLASS
-- ==========================================

class PhysicalCriteria (α : Type u) where

  -- The three conditions of physicality
  existsInSpacetime : α → Prop
  hasCausalEffect : α → Prop
  hasMeasurableEffect : α → Prop

  -- Universal proofs of all three conditions
  all_existsInSpacetime :
    ∀ a : α, existsInSpacetime a

  all_hasCausalEffect :
    ∀ a : α, hasCausalEffect a

  all_hasMeasurableEffect :
    ∀ a : α, hasMeasurableEffect a


-- ==========================================
-- 2. DEFINE WHAT PHYSICAL MEANS
-- ==========================================

def Physical {α : Type u}
    [pc : PhysicalCriteria α]
    (a : α) : Prop :=

  pc.existsInSpacetime a ∧
  pc.hasCausalEffect a ∧
  pc.hasMeasurableEffect a


-- ==========================================
-- 3. PROVE UNIVERSAL PHYSICALITY
-- ==========================================

theorem all_physical {α : Type u}
    [pc : PhysicalCriteria α]
    (a : α) :
    Physical a := by

  constructor
  · exact pc.all_existsInSpacetime a
  constructor
  · exact pc.all_hasCausalEffect a
  · exact pc.all_hasMeasurableEffect a


-- ==========================================
-- 4. DEFINE PHYSICAL TRANSITIONS
-- ==========================================

structure Transition (σ : Type u) where

  source : σ
  target : σ


-- Transition inherits physicality from its source and target
instance {σ : Type u} [PhysicalCriteria σ] : PhysicalCriteria (Transition σ) where
  existsInSpacetime t :=
    existsInSpacetime t.source ∧ existsInSpacetime t.target
  hasCausalEffect t :=
    hasCausalEffect t.source ∧ hasCausalEffect t.target
  hasMeasurableEffect t :=
    hasMeasurableEffect t.source ∧ hasMeasurableEffect t.target

  all_existsInSpacetime t := by
    exact ⟨all_existsInSpacetime t.source, all_existsInSpacetime t.target⟩
  all_hasCausalEffect t := by
    exact ⟨all_hasCausalEffect t.source, all_hasCausalEffect t.target⟩
  all_hasMeasurableEffect t := by
    exact ⟨all_hasMeasurableEffect t.source, all_hasMeasurableEffect t.target⟩


-- ==========================================
-- 5. DEFINE A COMPLETE CONFIGURATION
-- ==========================================

structure Configuration (σ : Type u) where

  states : Set σ
  transitions : Set (Transition σ)

  -- Every transition connects states
  -- contained within the configuration

  endpoints_in_states :
    ∀ t ∈ transitions,
      t.source ∈ states ∧
      t.target ∈ states


-- ==========================================
-- 6. DEFINE THE STATE AND TRANSITION SETS
-- ==========================================

def S {σ : Type u}
    (x : Configuration σ) : Set σ :=
  x.states

def T {σ : Type u}
    (x : Configuration σ) : Set (Transition σ) :=
  x.transitions


-- ==========================================
-- 7. THE PHYSICAL CONFIGURATION PREDICATE
-- ==========================================

def P {σ : Type u}
    [PhysicalCriteria σ]
    (x : Configuration σ) : Prop :=

  (∀ s ∈ S x, Physical s) ∧
  (∀ t ∈ T x, Physical t)


-- ==========================================
-- 8. PROVE EVERY CONFIGURATION SATISFIES P
-- ==========================================

theorem every_configuration_satisfies_P
    {σ : Type u}
    [PhysicalCriteria σ]
    (x : Configuration σ) :
    P x := by

  constructor

  -- Every state is physical
  · intro s hs
    exact all_physical s

  -- Every transition is physical
  -- (inherited from source and target)
  · intro t ht
    exact all_physical t
