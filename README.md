# An Explicit 27-Variable Quintic Counterexample to Artin's Conjecture over $`\mathbb{Q}_2`$ and Disproof of Ben Green's Open Problem #98

[![Palomar Registry](https://img.shields.io/badge/Palomar-PALOMAR--2026--12--04--000070-brightgreen)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-04-000070&version=1)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24852840.svg)](https://doi.org/10.5281/zenodo.24852840)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](lean-toolchain)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-lightgrey)](LICENSE)

## Abstract & Main Results

We construct an explicit homogeneous polynomial $`F \in \mathbb{Z}[x_0, \dots, x_{26}]`$ of **odd degree $`d = 5`$** in **$`n = 27 > 5^2 = 25`$ variables** that is **anisotropic over the $`2`$-adic field $`\mathbb{Q}_2`$**—that is, $`F(x) = 0`$ has only the trivial solution $`x = 0`$ in $`\mathbb{Q}_2^{27}`$ (and consequently only the trivial solution in $`\mathbb{Z}^{27}`$ and $`\mathbb{Q}^{27}`$).

This resolves two longstanding open questions in Diophantine geometry and number theory:

1. **First explicit odd-degree counterexample to Emil Artin's conjecture (1936):**
   Artin conjectured that every $`p`$-adic field $`\mathbb{Q}_p`$ is $`C_2`$, meaning every homogeneous polynomial of degree $`d`$ in $`n > d^2`$ variables over $`\mathbb{Q}_p`$ has a nontrivial zero in $`\mathbb{Q}_p^n`$. While Terjanian (1966) and subsequent authors constructed counterexamples of even degree (starting at $`d = 4`$, $`n = 18`$ over $`\mathbb{Q}_2`$), no odd-degree counterexample was previously known. Our quintic form $`F`$ proves that Artin's conjecture fails in odd degree $`d = 5`$ over $`\mathbb{Q}_2`$, establishing that $`p = 2`$ is a genuine exceptional prime in the Ax–Kochen–Birch–Lewis theory for quintics.

2. **Complete disproof of Ben Green's Open Problem #98:**
   For odd $`d \ge 3`$, let $`\nu(d)`$ denote the least integer such that every homogeneous polynomial $`F \in \mathbb{Z}[x_1, \dots, x_n]`$ of degree $`d`$ with $`n > \nu(d)`$ has a nontrivial integer zero. Problem #98 of Green's *100 Open Problems* asks for bounds on $`\nu(d)`$ and records the question of whether $`\nu(d) = d^2`$ for every odd $`d \ge 3`$ (formalized as `Green98.green_98` in `FormalConjectures/GreensOpenProblems/98.lean`). Because $`F`$ is an anisotropic integral quintic in $`27`$ variables, `Green98.green_98` is disproved **unconditionally** (`¬ (∀ d, Odd d → 3 ≤ d → nu d = d ^ 2)`), and—conditional on Birch's theorem for $`d = 5`$ (nonemptiness of the threshold set)—we obtain the lower bound $`\nu(5) \ge 27 > 25 = 5^2`$.

Every step of the construction and proof is formally verified in **Lean 4 (`v4.36.0`)** with **Mathlib (`v4.36.0`)**, with **zero `sorry`**, **zero `admit`**, **zero `native_decide`**, **zero compiler warnings** (`lake --wfail build`), and strictly the three standard axioms `[propext, Classical.choice, Quot.sound]`.

### Headline Formalized Theorems (`ArtinQuintic/Main.lean`, `namespace Green98`)

| Theorem | Lean 4 Statement | Mathematical Meaning |
| :--- | :--- | :--- |
| `Green98.not_hasNontrivialZero_5_27` | `¬ HasNontrivialZero 5 27` | There exists a homogeneous quintic in 27 variables with no nontrivial zero in $`\mathbb{Z}^{27}`$. |
| `Green98.disproof_green_98` | `¬ (∀ d : ℕ, Odd d → 3 ≤ d → nu d = d ^ 2)` | Unconditional disproof of Ben Green's Open Problem #98 (`Green98.green_98`). |
| `Green98.nu_five_ge_27` | `(∃ ν, ∀ n, ν < n → HasNontrivialZero 5 n) → 27 ≤ nu 5` | Conditional on Birch's theorem for $`d = 5`$, $`\nu(5) \ge 27 > 5^2`$. |
| `Green98.artin_odd_degree_5_Q2_counterexample` | `∃ F : MvPolynomial (Fin 27) ℤ, F.IsHomogeneous 5 ∧ ∀ x : Fin 27 → ℚ_[2], x ≠ 0 → MvPolynomial.aeval x F ≠ 0` | Explicit odd-degree ($`d = 5`$) counterexample to Artin's conjecture over $`\mathbb{Q}_2`$ in $`27 > 5^2`$ variables. |

---

## Historical Context & Prior Bounds

For a field $`K`$ and degree $`d \ge 1`$, a classical question of Artin (1936) asks whether every homogeneous form of degree $`d`$ in $`n > d^2`$ variables over $`K = \mathbb{Q}_p`$ has a nontrivial zero. Over $`\mathbb{Q}`$ (equivalently $`\mathbb{Z}`$), real obstructions force $`d`$ to be odd, and Birch (1957) proved that a finite threshold $`\nu(d)`$ exists for every odd $`d \ge 1`$.

| Year | Authors | Result |
| :---: | :--- | :--- |
| 1936 | E. Artin | Conjectures that $`\mathbb{Q}_p`$ is $`C_2`$ for all primes $`p`$: every degree-$`d`$ form in $`n > d^2`$ variables over $`\mathbb{Q}_p`$ is isotropic. |
| 1952 | D. J. Lewis | Proves Artin's conjecture for cubic forms ($`d = 3`$) over every $`p`$-adic field ($`n \ge 10`$). |
| 1957 | B. J. Birch | Proves that $`\nu(d) < \infty`$ exists over $`\mathbb{Q}`$ for every odd degree $`d`$. |
| 1962 | B. J. Birch & D. J. Lewis | Proves Artin's conjecture for quintic forms ($`d = 5`$) over $`p`$-adic fields of sufficiently large residue field cardinality. |
| 1965 | J. Ax & S. Kochen | Proves that for every degree $`d`$, Artin's conjecture holds over $`\mathbb{Q}_p`$ for all primes $`p \ge p_0(d)`$ outside a finite exceptional set. |
| 1966 | G. Terjanian | Disproves Artin's conjecture in **even** degree $`d = 4`$: constructs an anisotropic quartic in $`n = 18 > 4^2`$ variables over $`\mathbb{Q}_2`$. |
| 1994/1996 | D. B. Leep & C. C. Yeomans | Proves the first explicit prime bound for quintics ($`d = 5`$): every quintic in $`n \ge 26`$ variables over a $`p`$-adic field with residue field size $`q \ge 47`$ ($`q_0(5) \le 43`$) is isotropic. |
| 1998 | T. D. Wooley | Gives the first explicit (tower-type) upper bounds for Birch's theorem $`\nu(d)`$ for odd $`d \ge 7`$. |
| 2007 | D. R. Heath-Brown | Proves every integral cubic form in $`n \ge 14`$ variables has a nontrivial integer zero ($`\nu(3) \le 13`$). |
| 2010 | D. R. Heath-Brown | Lowers the $`p`$-adic quintic threshold over $`\mathbb{Q}_p`$ to $`p \ge 17`$ (and gives general $`p`$-adic bounds via Brauer induction). |
| 2013/2017 | J. H. Dumke | Improves the quintic residue-field bound to $`q_0(5) \le 9`$, proving Artin's conjecture for $`d = 5`$ over $`\mathbb{Q}_p`$ for all $`p \ge 11`$ and leaving only $`p \in \{2, 3, 5, 7\}`$. |
| 2024 | B. Green | Lists $`\nu(d)`$ as Problem #98 of *100 Open Problems*, noting that $`\nu(d) = d^2`$ was considered possible and that even the $`\mathbb{Q}_p`$ variant for $`d \ge 5`$ was wide open. |
| 2025 | A. Lampert, A. Snowden & T. Ziegler | Establishes polynomial upper bounds (in the number of equations $`s`$, for fixed odd degree $`d`$) for Birch's theorem. |
| 2026 | D. Bonolis, T. Browning, J. Glas & V. Y. Wang | Proves $`\nu(3) \le 9`$, settling the cubic case $`\nu(3) = 9 = 3^2`$. |
| **This work** | — | Constructs an explicit **27-variable quintic form** anisotropic over $`\mathbb{Q}_2`$ (and $`\mathbb{Z}`$), **unconditionally disproving** $`\nu(d) = d^2`$ for odd $`d \ge 3`$ (and proving $`\nu(5) \ge 27 > 5^2`$ in Lean conditional on Birch's theorem for $`d = 5`$) while showing **$`p = 2`$ is an exceptional prime** for Artin's conjecture in odd degree $`d = 5`$. |

---

## Complete Mathematical Exposition

### 1. The Three-Tier 2-Adic Descent Architecture

Partition the $`27 = 11 + 11 + 5`$ variables into three disjoint blocks:
- $`X = (x_0, \dots, x_{10})`$ ($`11`$ variables),
- $`Y = (y_0, \dots, y_{10})`$ ($`11`$ variables),
- $`Z = (z_0, \dots, z_4)`$ ($`5`$ variables).

Define the homogeneous degree-$`5`$ form $`F \in \mathbb{Z}[X, Y, Z]`$ by

```math
F(X, Y, Z) := H(X) + 4\,H(Y) + 16\,Q(Z),
```

where the two component forms satisfy the following local anisotropy properties:

**Mod-$`2`$ component $`Q \in \mathbb{Z}[z_0, \dots, z_4]`$:** homogeneous of degree $`5`$ and **anisotropic modulo $`2`$**:

```math
2 \mid Q(z) \implies 2 \mid z_i \quad \forall i \in \{0, \dots, 4\}.
```

**Mod-$`4`$ component $`H \in \mathbb{Z}[x_0, \dots, x_{10}]`$:** homogeneous of degree $`5`$ and **anisotropic modulo $`4`$**:

```math
4 \mid H(x) \implies 2 \mid x_i \quad \forall i \in \{0, \dots, 10\}.
```

Because $`\deg(F) = 5`$, scaling an even block by $`2`$ extracts a factor of $`2^5 = 32`$. The exponents $`2^0, 2^2, 2^4`$ ($`1, 4, 16`$) are chosen so that the three tiers interlock with zero slack in the $`2`$-adic valuation cycle $`0 \to 2 \to 4 \to 5`$:
- $`H(X) \equiv 0 \pmod{4}`$ forces $`2 \mid X`$, pushing $`H(X)`$ up to valuation $`\ge 5`$ (divisible by $`32`$);
- dividing by $`4`$ shifts $`4 H(Y)`$ to $`H(Y)`$ while keeping $`H(X)/4 = 8 H(X') \equiv 0 \pmod 4`$ and $`16 Q(Z)/4 = 4 Q(Z) \equiv 0 \pmod 4`$, forcing $`2 \mid Y`$ and $`H(Y) = 32 H(Y')`$;
- dividing by $`4`$ once more leaves $`2 H(X') + 8 H(Y') + Q(Z) = 0`$, forcing $`2 \mid Q(Z)`$ and hence $`2 \mid Z`$.

Crucially, $`11 + 11 + 5 = 27`$ exceeds the Artin threshold $`5^2 = 25`$ by $`2`$, whereas two copies of a $`10`$-variable mod-$`4`$ form plus $`5`$ variables would only achieve the Chevalley–Warning / Artin boundary $`10 + 10 + 5 = 25`$. Thus the entire problem reduces to constructing a mod-$`4`$ anisotropic quintic $`H`$ in $`11`$ variables (combined with an elementary mod-$`2`$ anisotropic quintic $`Q`$ in $`5`$ variables).

---

### 2. The 5-Variable Mod-2 Anisotropic Quintic $`Q(Z)`$

Define $`Q \in \mathbb{Z}[z_0, \dots, z_4]`$ as the sum of $`2^5 - 1 = 31`$ degree-$`5`$ monomials with coefficient $`+1`$:

```math
Q(z_0, \dots, z_4) := \sum_{\emptyset \neq S \subseteq \{0, 1, 2, 3, 4\}} z_{\min S}^{6 - |S|} \prod_{i \in S \setminus \{\min S\}} z_i.
```

Every nonempty subset $`S \subseteq \{0, 1, 2, 3, 4\}`$ satisfies $`1 \le |S| \le 5`$, so the exponent $`6 - |S| \ge 1`$ and the total degree of each term is $`(6 - |S|) + (|S| - 1) = 5`$.

> **Lemma 1 (`ArtinQuintic.formQ_anisotropic_mod2`).** For every $`z \in \mathbb{Z}^5`$, if $`2 \mid Q(z)`$, then $`2 \mid z_i`$ for all $`0 \le i \le 4`$.

*Proof.* In $`\mathbb{F}_2 = \mathbb{Z}/2\mathbb{Z}`$, $`a^k = a`$ for all $`a \in \mathbb{F}_2`$ and $`k \ge 1`$. Therefore

```math
Q(z) \equiv \sum_{\emptyset \neq S \subseteq \{0, 1, 2, 3, 4\}} \prod_{i \in S} z_i = \prod_{i=0}^4 (1 + z_i) - 1 \pmod 2.
```

If $`z_i \equiv 1 \pmod 2`$ for some $`i`$, then $`1 + z_i \equiv 0 \pmod 2`$, so $`\prod_{j=0}^4 (1 + z_j) \equiv 0 \pmod 2`$ and hence $`Q(z) \equiv 1 \pmod 2`$, contradicting $`2 \mid Q(z)`$. $`\square`$

---

### 3. Why Odd Degree Requires Odd-Order Symmetry: $`G = C_3 \wr C_3`$

In Terjanian's even-degree ($`d = 4`$) construction, full symmetric groups $`S_3`$ or $`S_n`$ can be used freely because $`f(-v) = f(v)`$. For **odd degree $`d`$**, any permutation symmetry of **even order** creates an immediate obstruction:

> **Parity Obstruction.** Suppose $`H \in \mathbb{Z}[x_0, \dots, x_{m-1}]`$ has odd degree $`d`$ and is invariant under a variable permutation $`\sigma`$ of even order $`2k`$. Setting $`\tau = \sigma^k`$ (an involution), choose a nonzero vector $`v \in \mathbb{Z}^m`$ with $`v_{\tau(i)} = -v_i`$ (e.g., $`v_a = 1`$, $`v_b = -1`$ on a $`2`$-cycle $`(a\ b)`$ of $`\tau`$, and $`0`$ elsewhere). Then
>
> ```math
> H(v) = H(\tau \cdot v) = H(-v) = (-1)^d H(v) = -H(v),
> ```
>
> so $`2 H(v) = 0`$ and hence $`H(v) = 0`$ identically over $`\mathbb{Z}`$ (and in particular modulo $`4`$, even though $`v`$ is primitive).

Consequently, a symmetry group $`G \le S_{11}`$ compatible with a mod-$`4`$ anisotropic odd-degree form must have **odd order**.

The maximal odd-order wreath subgroup acting on $`9`$ of the $`11`$ variables is

```math
G = C_3 \wr C_3 \le S_{11}, \qquad |G| = 3^3 \cdot 3 = 81.
```

Concretely, we represent elements of $`G`$ as quadruples $`g = (a, b, c, d) \in (\mathbb{Z}/3\mathbb{Z})^4`$, acting on $`\mathrm{Fin}\,11`$ by:
- rotating the three $`3`$-blocks $`\{0,1,2\}`$, $`\{3,4,5\}`$, $`\{6,7,8\}`$ internally by $`a, b, c \in \mathbb{Z}/3\mathbb{Z}`$ respectively,
- then cyclically shifting the three blocks by $`d \in \mathbb{Z}/3\mathbb{Z}`$,
- while fixing the two remaining coordinates $`9`$ and $`10`$.

This action is generated by the $`3`$-cycle $`(0\ 1\ 2)`$ and the block shift $`(0\ 3\ 6)(1\ 4\ 7)(2\ 5\ 8)`$. Under $`G`$, the $`2^{11} - 1 = 2{,}047`$ nonzero binary vectors in $`\mathbb{F}_2^{11}`$ collapse into exactly **95 canonical $`G`$-orbits** (`ArtinQuintic.canonicalDescs95`), parameterized by `CanonDesc = Fin 4 × Fin 4 × Fin 4 × Bool × Bool` (block Hamming-weight patterns normalized up to cyclic block shift, plus the two fixed bits $`x_9, x_{10}`$).

---

### 4. Two-Stage Mod-4 Taylor Expansion and Reed–Muller Lift

Write any integer vector $`x \in \mathbb{Z}^{11}`$ as $`x = u + 2v`$ with $`u \in \{0, 1\}^{11}`$ and $`v \in \mathbb{Z}^{11}`$. Expanding each monomial modulo $`4`$ yields the **mod-4 Taylor identity** (`ArtinQuintic.eval_add_two_mul_zmod4`):

```math
H(u + 2v) \equiv H(u) + 2 \sum_{i=0}^{10} v_i \frac{\partial H}{\partial x_i}(u) \pmod{4}.
```

For a fixed nonzero $`u \in \{0, 1\}^{11} \setminus \{0\}`$, $`H(u + 2v) \not\equiv 0 \pmod 4`$ holds for **all** $`v \in \mathbb{Z}^{11}`$ if and only if one of two mutually exclusive conditions holds:

1. **Odd value ($`H(u) \equiv 1 \pmod 2`$):** Then $`H(u + 2v) \equiv H(u) \equiv 1 \text{ or } 3 \pmod 4`$ for every $`v`$, automatically avoiding $`0 \pmod 4`$.
2. **Singular even value ($`H(u) \equiv 2 \pmod 4`$ and $`\nabla H(u) \equiv 0 \pmod 2`$):** Then the first-order term $`2 \sum_i v_i \frac{\partial H}{\partial x_i}(u)`$ vanishes modulo $`4`$ for every $`v`$, locking $`H(u + 2v) \equiv 2 \pmod 4`$ across the entire coset $`u + 2\mathbb{Z}^{11}`$.

Decomposing $`H \equiv H_0 + 2 H_1 \pmod 4`$ separates the construction into two linear/algebraic stages over $`\mathbb{F}_2`$:

**Stage 1 (Mod-$`2`$ singular-zero form $`H_0`$):** Choose a $`G`$-invariant homogeneous quintic $`H_0`$ with coefficients in $`\{0, 1\}`$ such that every nonzero zero $`u \in \mathbb{F}_2^{11} \setminus \{0\}`$ of $`H_0`$ is singular over $`\mathbb{F}_2`$:

```math
H_0(u) \equiv 0 \pmod 2 \implies \frac{\partial H_0}{\partial x_i}(u) \equiv 0 \pmod 2 \quad \forall i \in \{0, \dots, 10\}.
```

Note that $`2 H_1`$ does not affect $`H \bmod 2`$ or $`\nabla H \bmod 2`$.

**Stage 2 (Reed–Muller $`\mathbb{F}_2`$-linear lift $`H_1`$):** Let $`Z_0 = \{u \in \mathbb{F}_2^{11} \setminus \{0\} : H_0(u) \equiv 0 \pmod 2\}`$. On $`Z_0`$, we require $`H(u) \equiv H_0(u) + 2 H_1(u) \equiv 2 \pmod 4`$, which is the inhomogeneous $`\mathbb{F}_2`$-linear system

```math
H_1(u) \equiv 1 - \frac{H_0(u)}{2} \pmod 2 \qquad (\forall u \in Z_0)
```

for $`H_1`$ ranging over the $`G`$-invariant homogeneous quintic polynomials modulo $`2`$ (a subspace of the Reed–Muller code $`\mathrm{RM}(5, 11)`$ restricted to nonzero points). Because $`H_1(0) = 0`$ and the parity of $`\sum_{u \in \mathbb{F}_2^{11}} f(u)`$ constrains degree-$`\le 5`$ Boolean evaluations, a necessary condition on the singular locus is that $`|Z_0|`$ be odd (equivalently, the support $`\{u : H_0(u) \equiv 1 \pmod 2\}`$ has even cardinality).

#### Exact Verification Statistics for $`H`$

For our 69-orbit $`G`$-invariant quintic $`H`$:

- **95 canonical $`\mathbb{F}_2^{11} \setminus \{0\}`$ orbits under $`G = C_3 \wr C_3`$** (`ArtinQuintic.all_canonicalDescs95_ok`):
  - **$`78`$ orbits** ($`1{,}804`$ nonzero vectors in $`\mathbb{F}_2^{11}`$): $`H(u) \equiv 1 \pmod 2`$.
  - **$`17`$ orbits** ($`243 = 3^5`$ nonzero vectors in $`\mathbb{F}_2^{11}`$, an odd count): $`H(u) \equiv 2 \pmod 4`$ and $`\frac{\partial H}{\partial x_i}(u) \equiv 0 \pmod 2`$ for all $`0 \le i \le 10`$.
  - Total nonzero binary vectors accounted for: $`1{,}804 + 243 = 2{,}047 = 2^{11} - 1`$.

- **Exact residue distribution over all $`4^{11} = 4{,}194{,}304`$ vectors in $`(\mathbb{Z}/4\mathbb{Z})^{11}`$:**
  - All $`2^{11} = 2{,}048`$ even vectors satisfy $`32 \mid H(x)`$ (hence $`H(x) \equiv 0 \pmod 4`$).
  - Among all $`4^{11} - 2^{11} = 4{,}192{,}256`$ primitive vectors ($`x \notin (2\mathbb{Z}/4\mathbb{Z})^{11}`$):
    - $`H(x) \equiv 0 \pmod 4`$: **$`0`$** vectors,
    - $`H(x) \equiv 1 \pmod 4`$: **$`1{,}847{,}296`$** vectors,
    - $`H(x) \equiv 2 \pmod 4`$: **$`497{,}664`$** vectors ($`= 243 \times 2^{11}`$),
    - $`H(x) \equiv 3 \pmod 4`$: **$`1{,}847{,}296`$** vectors.
  - Note that $`1{,}847{,}296 + 1{,}847{,}296 = 3{,}694{,}592 = 1{,}804 \times 2^{11}`$ (exact symmetry $`H(-x) = -H(x)`$ pairs $`1 \pmod 4`$ and $`3 \pmod 4`$), and $`3{,}694{,}592 + 497{,}664 = 4{,}192{,}256`$.

---

### 5. Explicit 69-Orbit Specification of $`H(x_0, \dots, x_{10})`$

Let $`m_1, \dots, m_{69}`$ be the representative degree-$`5`$ monomials listed below. In the deduplicated $`1{,}427`$-term polynomial, each monomial $`m'`$ in the $`G`$-orbit $`G \cdot m_k`$ appears once with coefficient $`c_{\mathrm{orb}} \in \{1, 2, 3\}`$.

Because $`|G| = 81`$ is odd, every orbit's stabilizer size $`|\mathrm{Stab}_G(m_k)| = 81 / |G \cdot m_k| \in \{1, 3, 9, 27, 81\}`$ is invertible modulo $`4`$, with inverse $`1 \pmod 4`$ when $`|\mathrm{Stab}_G| \in \{1, 9, 81\}`$ and $`3 \pmod 4`$ when $`|\mathrm{Stab}_G| \in \{3, 27\}`$. Defining the **Reynolds weight**

```math
w_k := c_{\mathrm{orb}, k} \cdot |\mathrm{Stab}_G(m_k)|^{-1} \bmod 4 \in \{1, 2, 3\}
```

and setting

```math
\mathrm{basePoly}(x) := \sum_{k=1}^{69} w_k \, m_k(x), \qquad H(x) := \sum_{g \in G} \mathrm{basePoly}(x \circ g),
```

each distinct monomial $`m' \in G \cdot m_k`$ occurs $`|\mathrm{Stab}_G(m_k)|`$ times in the $`G`$-sum, so its coefficient in $`H`$ is

```math
w_k \cdot |\mathrm{Stab}_G(m_k)| \equiv c_{\mathrm{orb}, k} \pmod 4.
```

This representation eliminates all orbit deduplication in Lean 4 (`ArtinQuintic.orbits69`, `ArtinQuintic.formH`), makes homogeneity of degree $`5`$ immediate, and makes $`G`$-invariance `eval (x ∘ actFn g) formH = eval x formH` a one-line reindexing over $`G`$.

| # | $`c_{\mathrm{orb}}`$ | Orbit size | $`\vert\mathrm{Stab}_G\vert`$ | Reynolds weight $`w`$ | Representative monomial | `orbits69` tuple `(w, i0..i4)` |
|---:|---:|---:|---:|---:|---|---|
| 1 | 1 | 1 | 81 | 1 | $`x_{10}^5`$ | `⟨1, 10, 10, 10, 10, 10⟩` |
| 2 | 1 | 1 | 81 | 1 | $`x_9x_{10}^4`$ | `⟨1, 10, 10, 10, 10, 9⟩` |
| 3 | 1 | 1 | 81 | 1 | $`x_9^2x_{10}^3`$ | `⟨1, 10, 10, 10, 9, 9⟩` |
| 4 | 1 | 1 | 81 | 1 | $`x_9^4x_{10}`$ | `⟨1, 10, 9, 9, 9, 9⟩` |
| 5 | 1 | 1 | 81 | 1 | $`x_9^5`$ | `⟨1, 9, 9, 9, 9, 9⟩` |
| 6 | 1 | 9 | 9 | 1 | $`x_8x_9^4`$ | `⟨1, 9, 9, 9, 9, 8⟩` |
| 7 | 1 | 9 | 9 | 1 | $`x_8^2x_9^2x_{10}`$ | `⟨1, 10, 9, 9, 8, 8⟩` |
| 8 | 1 | 9 | 9 | 1 | $`x_8^3x_9x_{10}`$ | `⟨1, 10, 9, 8, 8, 8⟩` |
| 9 | 1 | 9 | 9 | 1 | $`x_8^3x_9^2`$ | `⟨1, 9, 9, 8, 8, 8⟩` |
| 10 | 2 | 9 | 9 | 2 | $`x_8^5`$ | `⟨2, 8, 8, 8, 8, 8⟩` |
| 11 | 1 | 9 | 9 | 1 | $`x_7x_8x_9x_{10}^2`$ | `⟨1, 10, 10, 9, 8, 7⟩` |
| 12 | 1 | 9 | 9 | 1 | $`x_7x_8x_9^2x_{10}`$ | `⟨1, 10, 9, 9, 8, 7⟩` |
| 13 | 1 | 9 | 9 | 1 | $`x_7x_8x_9^3`$ | `⟨1, 9, 9, 9, 8, 7⟩` |
| 14 | 1 | 9 | 9 | 1 | $`x_7x_8^2x_9^2`$ | `⟨1, 9, 9, 8, 8, 7⟩` |
| 15 | 1 | 9 | 9 | 1 | $`x_7^2x_8x_9x_{10}`$ | `⟨1, 10, 9, 8, 7, 7⟩` |
| 16 | 1 | 9 | 9 | 1 | $`x_7^2x_8^2x_9`$ | `⟨1, 9, 8, 8, 7, 7⟩` |
| 17 | 1 | 9 | 9 | 1 | $`x_7^2x_8^3`$ | `⟨1, 8, 8, 8, 7, 7⟩` |
| 18 | 1 | 9 | 9 | 1 | $`x_7^3x_8x_{10}`$ | `⟨1, 10, 8, 7, 7, 7⟩` |
| 19 | 1 | 3 | 27 | 3 | $`x_6x_7x_8x_{10}^2`$ | `⟨3, 10, 10, 8, 7, 6⟩` |
| 20 | 2 | 3 | 27 | 2 | $`x_6x_7x_8x_9x_{10}`$ | `⟨2, 10, 9, 8, 7, 6⟩` |
| 21 | 1 | 3 | 27 | 3 | $`x_6x_7x_8x_9^2`$ | `⟨3, 9, 9, 8, 7, 6⟩` |
| 22 | 2 | 9 | 9 | 2 | $`x_6x_7x_8^2x_{10}`$ | `⟨2, 10, 8, 8, 7, 6⟩` |
| 23 | 1 | 9 | 9 | 1 | $`x_6x_7x_8^2x_9`$ | `⟨1, 9, 8, 8, 7, 6⟩` |
| 24 | 1 | 9 | 9 | 1 | $`x_6x_7x_8^3`$ | `⟨1, 8, 8, 8, 7, 6⟩` |
| 25 | 1 | 9 | 9 | 1 | $`x_6x_7^2x_8^2`$ | `⟨1, 8, 8, 7, 7, 6⟩` |
| 26 | 1 | 27 | 3 | 3 | $`x_5x_8x_{10}^3`$ | `⟨3, 10, 10, 10, 8, 5⟩` |
| 27 | 1 | 27 | 3 | 3 | $`x_5x_8x_9x_{10}^2`$ | `⟨3, 10, 10, 9, 8, 5⟩` |
| 28 | 1 | 27 | 3 | 3 | $`x_5x_8^2x_9^2`$ | `⟨3, 9, 9, 8, 8, 5⟩` |
| 29 | 1 | 27 | 3 | 3 | $`x_5x_8^3x_{10}`$ | `⟨3, 10, 8, 8, 8, 5⟩` |
| 30 | 1 | 27 | 3 | 3 | $`x_5x_7x_8x_{10}^2`$ | `⟨3, 10, 10, 8, 7, 5⟩` |
| 31 | 1 | 27 | 3 | 3 | $`x_5x_7x_8x_9x_{10}`$ | `⟨3, 10, 9, 8, 7, 5⟩` |
| 32 | 1 | 27 | 3 | 3 | $`x_5x_7^2x_8x_{10}`$ | `⟨3, 10, 8, 7, 7, 5⟩` |
| 33 | 1 | 27 | 3 | 3 | $`x_5x_7^3x_8`$ | `⟨3, 8, 7, 7, 7, 5⟩` |
| 34 | 1 | 27 | 3 | 3 | $`x_5x_6x_7x_8^2`$ | `⟨3, 8, 8, 7, 6, 5⟩` |
| 35 | 1 | 27 | 3 | 3 | $`x_5^2x_8x_9^2`$ | `⟨3, 9, 9, 8, 5, 5⟩` |
| 36 | 1 | 27 | 3 | 3 | $`x_5^2x_8^2x_9`$ | `⟨3, 9, 8, 8, 5, 5⟩` |
| 37 | 1 | 27 | 3 | 3 | $`x_5^2x_8^3`$ | `⟨3, 8, 8, 8, 5, 5⟩` |
| 38 | 1 | 27 | 3 | 3 | $`x_5^2x_7x_8x_9`$ | `⟨3, 9, 8, 7, 5, 5⟩` |
| 39 | 1 | 27 | 3 | 3 | $`x_5^2x_7x_8^2`$ | `⟨3, 8, 8, 7, 5, 5⟩` |
| 40 | 1 | 27 | 3 | 3 | $`x_5^2x_7^2x_8`$ | `⟨3, 8, 7, 7, 5, 5⟩` |
| 41 | 1 | 27 | 3 | 3 | $`x_5^3x_8x_{10}`$ | `⟨3, 10, 8, 5, 5, 5⟩` |
| 42 | 1 | 27 | 3 | 3 | $`x_5^3x_7x_8`$ | `⟨3, 8, 7, 5, 5, 5⟩` |
| 43 | 1 | 27 | 3 | 3 | $`x_4x_5x_8x_{10}^2`$ | `⟨3, 10, 10, 8, 5, 4⟩` |
| 44 | 2 | 27 | 3 | 2 | $`x_4x_5x_8x_9x_{10}`$ | `⟨2, 10, 9, 8, 5, 4⟩` |
| 45 | 1 | 27 | 3 | 3 | $`x_4x_5x_8x_9^2`$ | `⟨3, 9, 9, 8, 5, 4⟩` |
| 46 | 1 | 27 | 3 | 3 | $`x_4x_5x_8^2x_{10}`$ | `⟨3, 10, 8, 8, 5, 4⟩` |
| 47 | 1 | 27 | 3 | 3 | $`x_4x_5x_8^2x_9`$ | `⟨3, 9, 8, 8, 5, 4⟩` |
| 48 | 2 | 27 | 3 | 2 | $`x_4x_5x_7x_8x_9`$ | `⟨2, 9, 8, 7, 5, 4⟩` |
| 49 | 1 | 27 | 3 | 3 | $`x_4x_5x_7x_8^2`$ | `⟨3, 8, 8, 7, 5, 4⟩` |
| 50 | 2 | 9 | 9 | 2 | $`x_4x_5x_6x_7x_8`$ | `⟨2, 8, 7, 6, 5, 4⟩` |
| 51 | 1 | 27 | 3 | 3 | $`x_4x_5^2x_8x_{10}`$ | `⟨3, 10, 8, 5, 5, 4⟩` |
| 52 | 1 | 27 | 3 | 3 | $`x_4x_5^2x_8x_9`$ | `⟨3, 9, 8, 5, 5, 4⟩` |
| 53 | 1 | 27 | 3 | 3 | $`x_4x_5^2x_8^2`$ | `⟨3, 8, 8, 5, 5, 4⟩` |
| 54 | 1 | 27 | 3 | 3 | $`x_4x_5^2x_7x_8`$ | `⟨3, 8, 7, 5, 5, 4⟩` |
| 55 | 1 | 27 | 3 | 3 | $`x_4x_5^3x_8`$ | `⟨3, 8, 5, 5, 5, 4⟩` |
| 56 | 2 | 27 | 3 | 2 | $`x_4^2x_5x_8x_{10}`$ | `⟨2, 10, 8, 5, 4, 4⟩` |
| 57 | 1 | 27 | 3 | 3 | $`x_4^2x_5x_8x_9`$ | `⟨3, 9, 8, 5, 4, 4⟩` |
| 58 | 1 | 27 | 3 | 3 | $`x_4^2x_5x_8^2`$ | `⟨3, 8, 8, 5, 4, 4⟩` |
| 59 | 2 | 27 | 3 | 2 | $`x_4^2x_5x_7x_8`$ | `⟨2, 8, 7, 5, 4, 4⟩` |
| 60 | 1 | 27 | 3 | 3 | $`x_4^3x_5x_8`$ | `⟨3, 8, 5, 4, 4, 4⟩` |
| 61 | 1 | 9 | 9 | 1 | $`x_3x_4x_5x_8x_{10}`$ | `⟨1, 10, 8, 5, 4, 3⟩` |
| 62 | 2 | 9 | 9 | 2 | $`x_3x_4x_5x_8x_9`$ | `⟨2, 9, 8, 5, 4, 3⟩` |
| 63 | 1 | 9 | 9 | 1 | $`x_3x_4x_5x_8^2`$ | `⟨1, 8, 8, 5, 4, 3⟩` |
| 64 | 1 | 9 | 9 | 1 | $`x_3x_4x_5x_7x_8`$ | `⟨1, 8, 7, 5, 4, 3⟩` |
| 65 | 3 | 27 | 3 | 1 | $`x_3x_4x_5^2x_8`$ | `⟨1, 8, 5, 5, 4, 3⟩` |
| 66 | 2 | 81 | 1 | 2 | $`x_2x_5x_7x_8x_9`$ | `⟨2, 9, 8, 7, 5, 2⟩` |
| 67 | 1 | 81 | 1 | 1 | $`x_2x_5x_7x_8^2`$ | `⟨1, 8, 8, 7, 5, 2⟩` |
| 68 | 1 | 27 | 3 | 3 | $`x_2x_5x_6x_7x_8`$ | `⟨3, 8, 7, 6, 5, 2⟩` |
| 69 | 3 | 81 | 1 | 3 | $`x_2x_4x_5x_7x_8`$ | `⟨3, 8, 7, 5, 4, 2⟩` |

Sum of orbit sizes: $`5 \cdot 1 + 3 \cdot 3 + 22 \cdot 9 + 36 \cdot 27 + 3 \cdot 81 = 1{,}427`$ distinct degree-$`5`$ monomials.

---

### 6. Complete Descent Proof over $`\mathbb{Z}`$ and $`\mathbb{Q}_2`$

> **Lemma 2 (`ArtinQuintic.formH_anisotropic_mod4`).** For every $`x \in \mathbb{Z}^{11}`$, if $`4 \mid H(x)`$, then $`2 \mid x_i`$ for all $`0 \le i \le 10`$.

*Proof.* Write $`x_i = u_i + 2v_i`$ with $`u_i \in \{0, 1\}`$. If $`u \neq 0`$, then by `exists_mem_canonicalDescs95` there exist $`g \in G`$ and $`c \in \mathrm{canonicalDescs95}`$ such that $`u \circ g = \mathrm{descToBool}(c)`$. By $`G`$-invariance of $`H`$, $`H(x) = H(x \circ g) = H(u \circ g + 2(v \circ g))`$. Applying the mod-$`4`$ Taylor expansion and the pure-kernel verification on all $`95`$ canonical descriptors (`all_canonicalDescs95_ok`), we have either $`H(u \circ g) \equiv 1 \pmod 2`$ or both $`H(u \circ g) \equiv 2 \pmod 4`$ and $`\nabla H(u \circ g) \equiv 0 \pmod 2`$; in either case $`H(x) \not\equiv 0 \pmod 4`$, a contradiction. Thus $`u = 0`$, i.e., $`2 \mid x_i`$ for all $`i`$. $`\square`$

> **Theorem A (`ArtinQuintic.formF_anisotropic_int`).** For every $`x \in \mathbb{Z}^{27} \setminus \{0\}`$, $`F(x) \neq 0`$.

*Proof.* We proceed by strong induction on $`N = \sum_{i=0}^{26} |x_i|`$. Suppose $`x = (X, Y, Z) \in \mathbb{Z}^{27} \setminus \{0\}`$ satisfies

```math
H(X) + 4 H(Y) + 16 Q(Z) = 0.
```

1. Reducing modulo $`4`$ gives $`4 \mid H(X)`$. By Lemma 2, $`2 \mid X`$, so $`X = 2 X'`$ with $`X' \in \mathbb{Z}^{11}`$, and degree-$`5`$ homogeneity gives $`H(X) = 32 H(X')`$.
2. Substituting and dividing by $`4`$ gives $`8 H(X') + H(Y) + 4 Q(Z) = 0`$, so $`4 \mid H(Y)`$. By Lemma 2, $`Y = 2 Y'`$ with $`Y' \in \mathbb{Z}^{11}`$ and $`H(Y) = 32 H(Y')`$.
3. Substituting and dividing by $`4`$ again gives $`2 H(X') + 8 H(Y') + Q(Z) = 0`$, so $`2 \mid Q(Z)`$. By Lemma 1, $`2 \mid Z`$.

Hence $`2 \mid x_i`$ for every $`i \in \mathrm{Fin}\,27`$. Setting $`y' = x / 2 \in \mathbb{Z}^{27} \setminus \{0\}`$, degree-$`5`$ homogeneity gives $`32 F(y') = F(x) = 0 \implies F(y') = 0`$, with strictly smaller $`\sum_{i=0}^{26} |y'_i| = N/2 < N`$, contradicting the induction hypothesis. $`\square`$

> **Theorem B (`ArtinQuintic.formF_anisotropic_padic`).** For every $`x \in \mathbb{Q}_2^{27} \setminus \{0\}`$, $`F(x) \neq 0`$.

*Proof.* Suppose for contradiction that $`x \in \mathbb{Q}_2^{27} \setminus \{0\}`$ satisfies $`F(x) = 0`$. Choose an index $`i_0 \in \mathrm{Fin}\,27`$ maximizing the $`2`$-adic norm $`\|x_i\|_2`$. Since $`x \neq 0`$, $`x_{i_0} \neq 0`$. Define $`y_i := x_{i_0}^{-1} x_i`$ for each $`i \in \mathrm{Fin}\,27`$. Then $`\|y_i\|_2 = \|x_i\|_2 / \|x_{i_0}\|_2 \le 1`$, so $`y \in \mathbb{Z}_2^{27}`$, $`y_{i_0} = 1`$, and by degree-$`5`$ homogeneity,

```math
F(y) = x_{i_0}^{-5} F(x) = 0 \quad \text{in } \mathbb{Z}_2.
```

Using the canonical ring homomorphisms $`\mathrm{toZModPow}_n : \mathbb{Z}_2 \to \mathbb{Z}/2^n\mathbb{Z}`$ (with kernel $`2^n \mathbb{Z}_2`$), Lemmas 1 and 2 lift directly to $`\mathbb{Z}_2`$ (`formH_anisotropic_mod4_padicInt`, `formQ_anisotropic_mod2_padicInt`). Running the same three-step descent in the integral domain $`\mathbb{Z}_2`$ (canceling $`4 \neq 0`$ twice) shows $`(2 : \mathbb{Z}_2) \mid y_i`$ for all $`i \in \mathrm{Fin}\,27`$. In particular $`(2 : \mathbb{Z}_2) \mid y_{i_0} = 1`$, contradicting that $`2`$ is a nonunit in $`\mathbb{Z}_2`$. $`\square`$

**Corollary (`Green98.disproof_green_98`, `Green98.nu_five_ge_27`).**
Theorem A immediately yields `¬ Green98.HasNontrivialZero 5 27`. Since `Green98.nu 5 = sInf {ν | ∀ n > ν, HasNontrivialZero 5 n}`:
- Unconditionally, `Green98.nu 5 ≠ 25` (if the threshold set were empty, `sInf ∅ = 0 ≠ 25`; if nonempty, `nu 5 = 25` would force `HasNontrivialZero 5 27`, contradiction). Hence `¬ (∀ d, Odd d → 3 ≤ d → nu d = d ^ 2)`.
- Assuming Birch's theorem for $`d = 5`$ (nonemptiness of the threshold set), `27 ≤ Green98.nu 5`.

---

## Formalization Architecture & Independent Verification

### Module Dependency Structure

```mermaid
flowchart LR
    Defs["ArtinQuintic.Defs"] --> Main["ArtinQuintic.Main"]
    Wreath["ArtinQuintic.WreathGroup"] --> Mod4["ArtinQuintic.Mod4FormH"]
    Mod4 --> Descent["ArtinQuintic.Descent"]
    Mod2["ArtinQuintic.Mod2FormQ"] --> Descent
    Descent --> Main
    Main --> Root["ArtinQuintic"]
```

| Module | Lines | Contents |
| :--- | ---: | :--- |
| [`ArtinQuintic/Defs.lean`](ArtinQuintic/Defs.lean) | 73 | Verbatim definitions `Green98.HasNontrivialZero` and `Green98.nu` matching `FormalConjectures/GreensOpenProblems/98.lean`, plus `nu_five_ne_25_of_not_hasNontrivialZero` and `nu_five_ge_27_of_not_hasNontrivialZero`. |
| [`ArtinQuintic/WreathGroup.lean`](ArtinQuintic/WreathGroup.lean) | 386 | Explicit group law and action of $`G = C_3 \wr C_3`$ (`GElement`, `actFn`, `gmulLeftEquiv`) and structural reduction of all nonzero vectors in $`\mathbb{F}_2^{11}`$ to `canonicalDescs95`. |
| [`ArtinQuintic/Mod2FormQ.lean`](ArtinQuintic/Mod2FormQ.lean) | 143 | 5-variable degree-5 form `formQ`, homogeneity (`formQ_isHomogeneous`), and algebraic proof of `formQ_anisotropic_mod2`. |
| [`ArtinQuintic/Mod4FormH.lean`](ArtinQuintic/Mod4FormH.lean) | 1,309 | 69-orbit $`G`$-symmetrized degree-5 form `formH`, $`G`$-invariance (`eval_formH_actFn`), mod-4 Taylor expansion (`eval_add_two_mul_zmod4`), and pure-kernel `decide` proof of `formH_anisotropic_mod4`. |
| [`ArtinQuintic/Descent.lean`](ArtinQuintic/Descent.lean) | 375 | 27-variable form `formF`, degree-5 homogeneity (`formF_isHomogeneous`), integer descent (`formF_anisotropic_int`), and full $`\mathbb{Q}_2`$ anisotropy (`formF_anisotropic_padic`). |
| [`ArtinQuintic/Main.lean`](ArtinQuintic/Main.lean) | 68 | All four headline theorems in `namespace Green98`. |
| [`ArtinQuintic.lean`](ArtinQuintic.lean) | 23 | Root library barrel import. |

### Verification Guarantees

- **Independent dual-kernel verification**: Permanently indexed and verified by both the Lean 4 kernel and the independent Rust kernel NanoDa at [Palomar Registry (`PALOMAR-2026-12-04-000070`)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-04-000070&version=1).
- **Zero `sorry` / `admit`**: Every theorem is completely proved.
- **Zero `native_decide`**: All finite checks (including all 95 canonical $`G`$-orbits of `formH` and all evaluations of `formQ`) are verified purely by Lean 4's trusted kernel (`decide`), with default heartbeats and recursion depth (no `maxHeartbeats` or `maxRecDepth` overrides).
- **Zero warnings**: Passes `lake --wfail build` cleanly with `autoImplicit = false` and `relaxedAutoImplicit = false`.
- **Standard axioms only**: Exact `#print axioms` output for every main theorem:

```text
'Green98.not_hasNontrivialZero_5_27' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green98.disproof_green_98' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green98.nu_five_ge_27' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green98.artin_odd_degree_5_Q2_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
'ArtinQuintic.formF_isHomogeneous' depends on axioms: [propext, Classical.choice, Quot.sound]
'ArtinQuintic.formF_anisotropic_int' depends on axioms: [propext, Classical.choice, Quot.sound]
'ArtinQuintic.formF_anisotropic_padic' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### Building & Reproducing Locally

Requires [elan](https://github.com/leanprover/elan) with Lean `v4.36.0` (configured automatically via `lean-toolchain`) and Mathlib `v4.36.0`:

```bash
lake exe cache get
lake --wfail build
```

To audit axioms directly after building:

```bash
lake env lean --stdin <<'EOF'
import ArtinQuintic
#print axioms Green98.not_hasNontrivialZero_5_27
#print axioms Green98.disproof_green_98
#print axioms Green98.nu_five_ge_27
#print axioms Green98.artin_odd_degree_5_Q2_counterexample
EOF
```

---

## References

- J. Ax and S. Kochen, *Diophantine problems over local fields I*, Amer. J. Math. **87** (1965), 605–630.
- B. J. Birch, *Homogeneous forms of odd degree in a large number of variables*, Mathematika **4** (1957), 102–105.
- B. J. Birch and D. J. Lewis, *On p-adic forms*, Michigan Math. J. **9** (1962), 53–57.
- D. Bonolis, T. Browning, J. Glas, and V. Y. Wang, *The Artin–Davenport conjecture on cubic forms*, arXiv:2610.08226 (2026).
- J. H. Dumke, *p-adic zeros of quintic forms*, Math. Comp. **86** (2017), 2469–2478, arXiv:1308.0999.
- B. Green, *100 Open Problems* (2024), Problem 98.
- D. R. Heath-Brown, *Cubic forms in 14 variables*, Invent. Math. **170** (2007), 199–230.
- D. R. Heath-Brown, *Zeros of p-adic forms*, Proc. London Math. Soc. (3) **100** (2010), 560–584.
- A. Lampert, A. Snowden, and T. Ziegler, *Polynomial bounds for Birch's theorem*, arXiv:2512.00697 (2025).
- D. B. Leep and C. C. Yeomans, *Quintic forms over p-adic fields*, J. Number Theory **57** (1996), 231–241.
- D. J. Lewis, *Cubic homogeneous polynomials over p-adic number fields*, Ann. of Math. (2) **56** (1952), 473–478.
- G. Terjanian, *Un contre-exemple à une conjecture d'Artin*, C. R. Acad. Sci. Paris Sér. A-B **262** (1966), A612.
- T. D. Wooley, *An explicit version of Birch's theorem*, Acta Arith. **85** (1998), 79–96.

## License

Apache License 2.0 — see [LICENSE](LICENSE).
