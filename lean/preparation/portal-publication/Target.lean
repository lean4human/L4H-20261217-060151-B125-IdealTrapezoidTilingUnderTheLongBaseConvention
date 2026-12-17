import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

The tiling predicate adapts Erdos634.Triangle.IsCongruentTriangleTileable
from Formal Conjectures (commit 9bc65daced6ad17f08f3fada894af359ce75c38b)
via the Lean4Human E634 minimum-1440 target.
-/

private abbrev E634Plane := EuclideanSpace ℝ (Fin 2)

private abbrev E634Triangle := Affine.Triangle ℝ E634Plane

private def E634SideLengths (triangle : E634Triangle) : Multiset ℝ :=
  {dist (triangle.points 0) (triangle.points 1),
   dist (triangle.points 1) (triangle.points 2),
   dist (triangle.points 2) (triangle.points 0)}

private def E634Point (horizontal vertical : ℝ) : E634Plane :=
  WithLp.toLp 2 (![horizontal, vertical] : Fin 2 → ℝ)

/-- The closed ideal trapezoid with short base `x` and equal legs of length `leg`. -/
private def E634IdealTrapezoid (x leg : ℝ) : Set E634Plane :=
  let height := leg * Real.sqrt 3 / 2
  convexHull ℝ (Set.range
    (![E634Point 0 0, E634Point (x + leg) 0,
       E634Point (x + leg / 2) height, E634Point (leg / 2) height] :
      Fin 4 → E634Plane))

private def E634IdealTrapezoidTileable (a b c : ℕ) (x leg : ℝ) : Prop :=
  ∃ tiles : Finset E634Triangle,
    (∀ tile ∈ tiles,
      E634SideLengths tile = ({(a : ℝ), (b : ℝ), (c : ℝ)} : Multiset ℝ)) ∧
    (∀ first ∈ tiles, ∀ second ∈ tiles,
      first ≠ second → first.interior ∩ second.interior = ∅) ∧
    (⋃ tile ∈ tiles, tile.closedInterior) = E634IdealTrapezoid x leg

/--
Yan X Zhang, arXiv:2512.22696v4, Conjecture 5 (p. 13), with the long-base
convention of Section 2.2 (p. 3).
-/
def wishpool_target_prop : Prop :=
  ∀ (a b c : ℕ), 0 < a → 0 < b → 0 < c →
    Nat.Coprime a b → Nat.Coprime a c → Nat.Coprime b c →
    c ^ 2 = a ^ 2 + a * b + b ^ 2 →
    ∀ (x leg : ℝ), 0 < x → 0 < leg →
      let y := x + leg
      E634IdealTrapezoidTileable a b c x leg ↔
        ((c : ℝ) ^ 2 - (a : ℝ) - (b : ℝ) < x ∧
         ∃ k : ℤ, y = ((a : ℝ) * (b : ℝ)) * (k : ℝ))
