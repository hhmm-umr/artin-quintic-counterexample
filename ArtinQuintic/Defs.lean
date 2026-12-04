/-
Copyright 2026 The Artin Quintic Green 98 Lean Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Order.Lattice.Nat
public import Mathlib.RingTheory.MvPolynomial.Homogeneous

@[expose] public section

/-!
# Verbatim Definitions for Ben Green's Open Problem #98

These definitions match `FormalConjectures/GreensOpenProblems/98.lean` character-for-character.
-/

namespace Green98

/--
`HasNontrivialZero d n` says that every homogeneous polynomial $F \in \mathbb{Z}[x_1, \dots, x_n]$
of degree `d` has a zero $x \in \mathbb{Z}^n \setminus \{0\}$.
-/
def HasNontrivialZero (d n : ℕ) : Prop :=
  ∀ F : MvPolynomial (Fin n) ℤ, F.IsHomogeneous d →
    ∃ x : Fin n → ℤ, x ≠ 0 ∧ MvPolynomial.eval x F = 0

/--
`nu d` is $\nu(d)$, the least $\nu$ such that `HasNontrivialZero d n` holds for all $n > \nu$.
-/
noncomputable def nu (d : ℕ) : ℕ :=
  sInf {ν : ℕ | ∀ n : ℕ, ν < n → HasNontrivialZero d n}

/-- Any failure of `HasNontrivialZero 5 27` unconditionally refutes `nu 5 = 25` (without even
assuming Birch's theorem). -/
theorem nu_five_ne_25_of_not_hasNontrivialZero (h : ¬ HasNontrivialZero 5 27) :
    nu 5 ≠ 25 := by
  intro heq
  let S : Set ℕ := {ν : ℕ | ∀ n : ℕ, ν < n → HasNontrivialZero 5 n}
  have hne : S.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have h0 : nu 5 = 0 := by
      change sInf S = 0
      rw [hemp, Nat.sInf_empty]
    omega
  have hmem : nu 5 ∈ S := Nat.sInf_mem hne
  rw [heq] at hmem
  exact h (hmem 27 (by omega))

/-- Conditional on Birch's theorem (nonemptiness of the threshold set), `¬ HasNontrivialZero 5 27`
gives the explicit lower bound `27 ≤ nu 5`. -/
theorem nu_five_ge_27_of_not_hasNontrivialZero (h : ¬ HasNontrivialZero 5 27)
    (hbirch : ∃ ν : ℕ, ∀ n : ℕ, ν < n → HasNontrivialZero 5 n) :
    27 ≤ nu 5 := by
  have hne : {ν : ℕ | ∀ n : ℕ, ν < n → HasNontrivialZero 5 n}.Nonempty := hbirch
  have hmem : ∀ n : ℕ, nu 5 < n → HasNontrivialZero 5 n := Nat.sInf_mem hne
  by_contra hlt
  push Not at hlt
  exact h (hmem 27 hlt)

end Green98
