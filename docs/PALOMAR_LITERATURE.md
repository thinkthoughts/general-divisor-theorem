# Literature and Novelty Audit — General Divisor Theorem

Task: RPI-GDT-PALOMAR-002 §6; citations re-checked in RPI-GDT-PALOMAR-003 (§8).
Prepared 2026-11-05 by an AI agent (Claude, model `claude-opus-5-5`) from web searches
and the open-access text of the cited sources where available.
This audit reports what the located literature establishes. It makes no novelty claim.
A search that fails to locate a statement is recorded as exactly that, and carries no
weight as evidence of originality.

Notation follows the source paper. For positive integers `N, m` and an integer `a`, let
`d = rad(gcd(m, N))`, `R = rad(N)/d` and `T_min = mR`, with
`S(L) = {1 ≤ n ≤ L : n ≡ a (mod m), gcd(n, N) = 1}`.

## 1. Priority question: is `T_min = m·rad(N)/rad(gcd(m,N))` stated explicitly?

**Finding: an explicit statement in this generality was not located. Each ingredient is
standard, and the formula follows by a short CRT argument.**

What was located:

* **Coprimality indicator, m = 1, squarefree N.** Ziller (arXiv:2007.01808) states, inside
  the proof of Lemma 1.3, that the smallest period of the set of integers coprime to the
  primorial `p_k#` is `p_k#`. He gives a short argument and cites no prior source. This is
  GDT's `T_min` for `m = 1` and squarefree `N = p_k#`.
* **Coprimality depends only on the radical.** That `gcd(n, N) = 1` depends only on
  `n mod rad(N)` is textbook material, and the Jacobsthal-function literature relies on it:
  Ziller–Morack (arXiv:1611.03310, Remark 1.1) note that Jacobsthal's function is
  determined by its values on products of distinct primes.
* **Smallest periods of arithmetic functions are an active topic.** Exact (smallest)
  periods of explicit arithmetic functions are research results. Farhi–Kane (Proc. AMS
  2009) determine the smallest period of `g_k(n) = n(n+1)…(n+k)/lcm(n,…,n+k)`.
  Hong–Qian (Proc. Edinburgh Math. Soc. 2011) extend this to arithmetic progressions and
  give separate answers for `gcd(a,b) = 1` and `gcd(a,b) > 1`. These papers concern a
  different function from GDT's indicator, and they show that "exact minimal period" is
  treated as a substantive result class.

Equivalent forms a search should also target, all equal to `T_min` for positive `m, N`:

* `lcm(m, rad N)`, because `gcd(m, rad N) = rad(gcd(m, N))`;
* `m · rad(N)/gcd(m, rad N)`;
* `m · ∏_{p | N, p ∤ m} p`.

Searches for "minimal/least/smallest period" combined with "coprime to N" or "relatively
prime", "residue class" or "arithmetic progression", and "lcm" or "rad", in standard and
extended mode on 2026-11-05, returned none of these forms as a stated theorem about the
indicator `𝟙[n ≡ a (mod m), gcd(n, N) = 1]`.

**Scope of the search.** It covered public web, arXiv and open-access journals. The
following were outside it: MathSciNet and zbMATH full-text queries; textbooks checked
page by page (Hardy–Wright, Apostol, Niven–Zuckerman–Montgomery, Ireland–Rosen);
Sándor–Mitrinović–Crstici, *Handbook of Number Theory I*; and the problem literature
(e.g. Monthly problems, olympiad collections), where a result of this size is
plausibly recorded. The recommended wording (§6) reflects this scope.

## 2. Standard results already in the literature

| GDT component | Located precedent | Relationship |
|---|---|---|
| Dichotomy: empty when `gcd(a, d) > 1` | Tóth, Menon survey, Lemma 2.1 (count is 0 unless `(x, d) = 1`, for `d ∣ n`) | same dichotomy on the residue; GDT drops the hypothesis `m ∣ N` |
| Count `φ(R)` per period | Tóth Lemma 2.1: for `d ∣ n`, `#{1 ≤ a ≤ n : (a,n)=1, a ≡ x (mod d)} = φ(n)/φ(d)` when `(x,d)=1`. Tóth calls it well known and cites Apostol, Th. 5.32 | for `m ∣ N` the GDT count over the period `N` equals `φ(N)/φ(m)`; GDT states the count per minimal period, for every `m` |
| Count in a window (m = 1) | Mathlib `Nat.filter_coprime_Ico_eq_totient`: `#{x ∈ [n, n+a) : gcd(a,x)=1} = φ(a)` | GDT's arbitrary-window count generalizes this to residue classes and to the window `T_min` |
| Exact count with remainder | Legendre-type inclusion–exclusion `Σ_{e∣N} μ(e)(⌊L/e⌋ …)`; for progressions, Ayad–Kihel Lemma 1, which counts the terms of `a, a+b, …, a+(m−1)b` divisible by `d` (0 if `gcd(b, d) ≠ 1`, else `⌊m/d⌋ + ε_d`, assuming `gcd(a, b) = 1`) | Lemma 1 is the inclusion–exclusion building block; its dichotomy concerns the common difference `b`, not the residue. GDT replaces the Möbius sum with the periodic decomposition `q·φ(R) + |S(s)|` |
| Correction identity `d/φ(d)` | `φ(mn) = φ(m)φ(n)·g/φ(g)`, `g = gcd(m,n)`: Apostol, Th. 2.5(b) (confirmed by two independent secondary sources, §8); formalized in Mathlib as `Nat.totient_gcd_mul_totient_mul` | same arithmetic content: `n/φ(n)` depends only on `rad n` ("exponent-blindness"), so `g/φ(g) = d/φ(d)` |
| Exponent-blindness `k/φ(k) = rad k/φ(rad k)` | Euler product `φ(k)/k = ∏_{p∣k}(1 − 1/p)`, standard (Hardy–Wright, Ch. XVI) | identical |
| CRT bijection used throughout | Chinese Remainder Theorem, standard (Hardy–Wright; Conrad, *The Chinese remainder theorem*) | identical |

## 3. Equivalent formulations

* **Admissibility.** `gcd(a, rad(gcd(m, N))) = 1 ⇔ gcd(a, gcd(m, N)) = 1 ⇔ gcd(a, m, N) = 1`.
  The triple-gcd form is the classical condition for a progression `a + mℤ` to meet the
  units mod `N`. It appears verbatim as the definition of a "good" progression in
  Larsen–Norton–Zykoski, arXiv:2009.00174, Definition 7.4. The paper's example `N = 5, m = 6, a = 2`, where
  `gcd(a, m) > 1` yet the class is admissible, is the familiar point that the relevant
  modulus is `gcd(m, N)` rather than `m`.
* **Minimal period.** `T_min = lcm(m, rad N)` (§1).
* **Correction factor.** `C(N, m) = d/φ(d) = gcd(m,N)/φ(gcd(m,N)) = ∏_{p ∣ gcd(m,N)} p/(p−1)`.
* **Per-period density.** `φ(R)/(mR) = (1/m)·∏_{p ∣ N, p ∤ m}(1 − 1/p)`, i.e. the residue
  condition already enforces coprimality to the shared primes.

## 4. Potentially distinctive features of the GDT statement

These are features of the **formulation**. None is a claim of mathematical novelty.

1. **One statement for arbitrary positive `m` and `N`.** The located precedents assume
   `m ∣ N` (Tóth Lemma 2.1) or a squarefree primorial modulus with `m = 1` (Ziller), or
   count divisibility by inclusion–exclusion (Ayad–Kihel).
   GDT packages the dichotomy, minimal period, per-period count and correction factor
   without these hypotheses.
2. **The minimal period, stated as a theorem with sharp admissibility.** Minimality is
   given in the strong form "every positive period is a multiple of `T_min`". An explicit
   statement of this kind was not located (§1, with its scope caveats).
3. **Exact, non-asymptotic correction to the naive independence heuristic**
   `φ(N)/(Nm)`, isolated as the factor `d/φ(d)` from the shared primes alone.
4. **Arbitrary-window counts** for every window of length `T_min`, beyond the
   canonical window `[1, T_min]`.

## 5. Formalization contributions, independent of mathematical novelty

* A kernel-checked Lean 4 / Mathlib proof of all components, with no `sorry` and only
  `propext`, `Classical.choice` and `Quot.sound`, accepted by Lean's kernel and the
  independent NanoDa and con-ron checkers (see `PALOMAR_READINESS.md`).
* **Mathlib coverage.** The located Mathlib results cover the `m = 1` window count
  (`Nat.filter_coprime_Ico_eq_totient`), the overlapping-moduli totient identity
  (`Nat.totient_gcd_mul_totient_mul`) and progression counts in intervals
  (`Nat.count_modEq_card`). The grep found no Mathlib statement of the minimal period
  of the coprimality indicator or of its restriction to a residue class.
* A Mathlib-only Challenge, stated so a reader can audit it, with every definition
  bridged to standard notions: `GDT.rad = UniqueFactorizationMonoid.radical`
  (compared theorem `rad_eq_radical`).
* Possible upstream material for Mathlib: the minimal-period and window-count lemmas are
  candidates for general-purpose API (e.g. a `Function.Periodic`-style formulation).

## 6. Research audience and supported conclusions

**Plausible audiences.**

* Elementary and combinatorial number theory: sieve heuristics, and work on coprime
  residues in progressions. Examples are the Jacobsthal-function computations
  (Hagedorn, Math. Comp. 2009; Costello–Watts, Math. Comp. 2015; Ziller–Morack,
  arXiv:1611.03310), which manipulate exactly these periodic patterns.
* The literature on exact/smallest periods of arithmetic functions (Farhi–Kane;
  Hong–Qian; Hong–Yang).
* Formalized mathematics: Mathlib's elementary number theory, and benchmark or registry
  use of small, fully specified theorems.

**Supported conclusions.**

1. Every individual component of GDT is either classical (dichotomy, count for
   `m ∣ N`, totient identity, exponent-blindness, CRT) or follows from classical facts
   by a short CRT argument (the general minimal period).
2. A single explicit statement of the minimal-period formula
   `T_min = m·rad(N)/rad(gcd(m,N))` for this indicator, in this generality, was not
   located within the stated search scope. This is a statement about the search. It
   is not evidence of priority.
3. Novelty is **unknown**. Accurate wording for Palomar: "an exact, unified formulation
   of classical facts about reduced residues in arithmetic progressions, with the
   minimal period made explicit. Its components are standard. We have not located the
   unified statement or the explicit minimal-period formula in the literature, and we
   make no priority claim."
4. **Notability risk.** Palomar's editorial test asks whether the result could warrant a
   research paper or serious research note. The result is elementary. The strongest
   honest case rests on its exactness, its sharp admissibility, its unification of
   several classical special cases, and the verified formalization, together with an
   identified audience. A rejection on notability remains a realistic outcome.

## 7. Conclusion on the priority question (preserved)

**An explicit statement of the general minimal-period formula was not located within the
search scope. This does not establish novelty or priority.** No originality is claimed
because the exact formulation was not found.

## 8. Citation verification (RPI-GDT-PALOMAR-003)

| Ref | Checked against | Status |
|---|---|---|
| [1] Apostol Th. 2.5(b) | Mathlib commit note: "`totient_gcd_mul_totient_mul` is Theorem 2.5(b) in Apostol (1976)"; Physics Forums thread quoting Th. 2.5(b) | **Confirmed** (secondary; no copy consulted) |
| [1] Apostol Th. 5.32 | Tóth [8] cites "Apostol [2, Th. 5.32]"; a lecture deck following Apostol's numbering places "If d∣k then U_k = union of φ(k)/φ(d) RRS mod d" in §5.11 | **Qualified**: consistent with secondary sources, theorem number unverified against a copy |
| [2] Ayad–Kihel | publisher PDF (emis.univie.ac.at): title, authors, JIS 11 (2008), Article 08.5.5 | **Confirmed**. The lemma's content was corrected in §2 (Lemma 1 is attributed there to a companion paper) |
| [3] Costello–Watts | reference list of arXiv:1708.05415; UCD research repository copy | **Confirmed** (bibliographic data from the reference list) |
| [4] Farhi–Kane | AMS journal page: Proc. AMS 137 (2009), 1933–1939, DOI 10.1090/S0002-9939-08-09730-X | **Confirmed** |
| [5] Hagedorn | reference list of arXiv:1708.05415 | **Confirmed** (bibliographic data from the reference list) |
| [7] Hong–Qian | Cambridge PDF header: Proc. Edinburgh Math. Soc. (2011) 54, 431–441, DOI 10.1017/S0013091509000431 | **Confirmed**; smallest-period result for `g_{k,a,b}` as described |
| [8] Tóth | DOAJ / publisher: Acta Univ. Sapientiae, Math. 15 (2023), no. 1, 142–197, DOI 10.2478/ausm-2023-0009; arXiv:2110.07271 Lemma 2.1 | **Confirmed**, including Lemma 2.1 content and its "well-known … Apostol [2, Th. 5.32]" attribution |
| [9] Ziller | ar5iv text of arXiv:2007.01808: single author Mario Ziller; "The smallest period of C(k) and D(k) is also p_k#" in the proof of Lemma 1.3 | **Confirmed** |
| [10] Ziller–Morack | ar5iv text of arXiv:1611.03310: authors Mario Ziller and John F. Morack; Remark 1.1 and the sentence after it ("determined by its values for products of distinct primes") | **Confirmed** |
| [11] Larsen–Norton–Zykoski | arXiv abstract page 2009.00174 | **Confirmed**: authors Anne Larsen, Chaya Norton, Bradley Zykoski |
| [12] Wikipedia | identity list on "Euler's totient function" | **Confirmed** (tertiary source, retained only as a pointer) |
| [13] Mathlib | `grep` of the pinned Mathlib checkout | **Confirmed** |

## 9. References

1. T. M. Apostol, *Introduction to Analytic Number Theory*, Springer UTM, 1976. Th. 2.5(b)
   for `φ(mn) = φ(m)φ(n)·d/φ(d)` (confirmed, §8); Th. 5.32 as cited by Tóth [8] (qualified,
   §8).
2. M. Ayad and O. Kihel, "On the Number of Subsets Relatively Prime to an Integer",
   *Journal of Integer Sequences* 11 (2008), Article 08.5.5.
   https://emis.univie.ac.at/journals/JIS/VOL11/Ayad/ayad3.pdf
3. F. Costello and P. Watts, "An upper bound on Jacobsthal's function", *Math. Comp.* 84
   (2015), 1389–1399. (Cited in arXiv:1708.05415 and via UCD repository.)
4. B. Farhi and D. Kane, "New results on the least common multiple of consecutive
   integers", *Proc. Amer. Math. Soc.* 137 (2009), 1933–1939.
   DOI 10.1090/S0002-9939-08-09730-X
5. T. R. Hagedorn, "Computation of Jacobsthal's function h(n) for n < 50", *Math. Comp.* 78
   (2009), 1073–1087.
5a. S. Hong and Y. Yang, "On the periodicity of an arithmetical function", *C. R. Math. Acad.
   Sci. Paris* 346 (2008), 717–721 (as listed in the reference list of [4]).
6. G. H. Hardy and E. M. Wright, *An Introduction to the Theory of Numbers*, Oxford
   University Press (Ch. VIII CRT, Ch. XVI arithmetic functions).
7. S. Hong and G. Qian, "The least common multiple of consecutive arithmetic progression
   terms", *Proc. Edinburgh Math. Soc.* 54 (2011), 431–441. DOI 10.1017/S0013091509000431
8. L. Tóth, "Proofs, generalizations and analogs of Menon's identity: a survey",
   *Acta Univ. Sapientiae, Mathematica* 15 (2023), no. 1, 142–197.
   DOI 10.2478/ausm-2023-0009; arXiv:2110.07271 (Lemma 2.1).
9. M. Ziller, "On differences between consecutive numbers coprime to primorials",
   arXiv:2007.01808 (Lemma 1.3 and proof).
10. M. Ziller and J. F. Morack, "Algorithmic concepts for the computation of Jacobsthal's
    function", arXiv:1611.03310.
11. A. Larsen, C. Norton and B. Zykoski, "Strongly Obtuse Rational Lattice Triangles",
    arXiv:2009.00174, Definition 7.4 ("good" progression, `gcd(a, b, n) = 1`).
12. Wikipedia, "Euler's totient function", identity list (`φ(mn) = φ(m)φ(n)·d/φ(d)`),
    accessed 2026-11-05.
13. Mathlib (rev `065356127b1dc0016f66b7283ce0ce2c4055aa55`): `Nat.filter_coprime_Ico_eq_totient`,
    `Nat.totient_gcd_mul_totient_mul` (Mathlib/Data/Nat/Totient.lean), `Nat.count_modEq_card`
    (Mathlib/Data/Int/CardIntervalMod.lean), `Nat.radical_eq_prod_primeFactors`
    (Mathlib/RingTheory/Radical/NatInt.lean).
