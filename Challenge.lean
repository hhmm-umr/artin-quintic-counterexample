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

public import Mathlib.NumberTheory.Padics.PadicNumbers
public import Mathlib.Order.Lattice.Nat
public import Mathlib.RingTheory.MvPolynomial.Homogeneous

@[expose] public section

/-!
# Challenge: 27-Variable Quintic Counterexample to Artin's Conjecture over `ℚ_[2]` and Disproof of Ben Green's Open Problem #98

This file states the four headline theorems independently using only Mathlib imports:

1. `Green98.not_hasNontrivialZero_5_27`: There exists a homogeneous degree-5 form in 27 variables
   over `ℤ` with no nontrivial integer zero (`¬ Green98.HasNontrivialZero 5 27`).
2. `Green98.disproof_green_98`: Unconditional disproof of Ben Green's Open Problem #98
   (`¬ (∀ d : ℕ, Odd d → 3 ≤ d → Green98.nu d = d ^ 2)`), matching
   `FormalConjectures/GreensOpenProblems/98.lean` verbatim.
3. `Green98.nu_five_ge_27`: Conditional on Birch's theorem for degree 5 (stated as an explicit
   hypothesis), `27 ≤ Green98.nu 5`.
4. `Green98.artin_odd_degree_5_Q2_counterexample`: Explicit odd-degree (`d = 5`) counterexample to
   Emil Artin's conjecture (1936) over `ℚ_[2]` in `27 > 5 ^ 2` variables.
-/

namespace Green98

/--
`HasNontrivialZero d n` says that every homogeneous polynomial $F \in \mathbb{Z}[x_1, \dots, x_n]$
of degree `d` has a zero $x \in \mathbb{Z}^n \setminus \{0\}$.
Matches `FormalConjectures/GreensOpenProblems/98.lean` verbatim.
-/
def HasNontrivialZero (d n : ℕ) : Prop :=
  ∀ F : MvPolynomial (Fin n) ℤ, F.IsHomogeneous d →
    ∃ x : Fin n → ℤ, x ≠ 0 ∧ MvPolynomial.eval x F = 0

/--
`nu d` is $\nu(d)$, the least $\nu$ such that `HasNontrivialZero d n` holds for all $n > \nu$.
Matches `FormalConjectures/GreensOpenProblems/98.lean` verbatim.
-/
noncomputable def nu (d : ℕ) : ℕ :=
  sInf {ν : ℕ | ∀ n : ℕ, ν < n → HasNontrivialZero d n}

/-- There exists a homogeneous quintic form in 27 variables over `ℤ` with no nontrivial integer
zero. -/
theorem not_hasNontrivialZero_5_27 : ¬ HasNontrivialZero 5 27 := by
  sorry

/-- **Disproof of Ben Green's Open Problem #98** (`Green98.green_98`): it is false that
`nu d = d ^ 2` for every odd `d ≥ 3`. -/
theorem disproof_green_98 : ¬ (∀ d : ℕ, Odd d → 3 ≤ d → nu d = d ^ 2) := by
  sorry

/-- Conditional on Birch's theorem for degree 5 (nonemptiness of the threshold set),
`27 ≤ nu 5`. -/
theorem nu_five_ge_27
    (hbirch : ∃ ν : ℕ, ∀ n : ℕ, ν < n → HasNontrivialZero 5 n) :
    27 ≤ nu 5 := by
  sorry

/-- **Odd-Degree Counterexample to Artin's Conjecture over `ℚ_[2]`**: there exists a homogeneous
degree-5 integer polynomial in `27 > 5 ^ 2` variables with no nontrivial zero in `ℚ_[2] ^ 27`. -/
theorem artin_odd_degree_5_Q2_counterexample :
    ∃ F : MvPolynomial (Fin 27) ℤ, F.IsHomogeneous 5 ∧
      ∀ x : Fin 27 → ℚ_[2], x ≠ 0 → MvPolynomial.aeval x F ≠ 0 := by
  sorry

end Green98
