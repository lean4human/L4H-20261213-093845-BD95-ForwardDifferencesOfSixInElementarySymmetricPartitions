import Mathlib

open scoped BigOperators

-- The bound on the number of parts decreases with each positive part chosen.
private def boundedPartitions : ℕ → ℕ → ℕ → Finset (List ℕ)
  | 0, weight, _ => if weight = 0 then {[]} else ∅
  | slots + 1, weight, maxPart =>
      if weight = 0 then {[]}
      else
        (Finset.Icc 1 (min weight maxPart)).biUnion fun part =>
          (boundedPartitions slots (weight - part) part).image (List.cons part)

private def partitionsOf (weight : ℕ) : Finset (List ℕ) :=
  boundedPartitions weight weight weight

-- Distinct choices of positions can produce equal parts in the image partition.
private def symmetricProducts (k : ℕ) (parts : List ℕ) : Multiset ℕ :=
  ((Finset.range parts.length).powersetCard k).val.map fun positions =>
    ∏ i ∈ positions, (parts[i]?).getD 1

private def imageMultiplicitySix (k n : ℕ) : ℤ :=
  let eligible := (partitionsOf n).filter fun parts => k ≤ parts.length
  ∑ image ∈ eligible.image (symmetricProducts k), (image.count 6 : ℤ)

private def partitionMultiplicity (part : ℕ) (weight : ℤ) : ℤ :=
  if weight < 0 then 0
  else ∑ parts ∈ partitionsOf weight.toNat, (parts.count part : ℤ)

private def forwardDifference : ℕ → (ℕ → ℤ) → ℕ → ℤ
  | 0, sequence, n => sequence n
  | order + 1, sequence, n =>
      forwardDifference order sequence (n + 1) - forwardDifference order sequence n

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), 2 ≤ k →
    forwardDifference (k - 1) (imageMultiplicitySix k) n =
      partitionMultiplicity 6 n + partitionMultiplicity 2 ((n : ℤ) - 2) -
        partitionMultiplicity 3 ((n : ℤ) - 2)
