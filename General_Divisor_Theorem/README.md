# General Divisor Theorem

This directory provides a Lean formalization benchmark for the
General Divisor Theorem and a complete machine-checked solution.

## Source

*The General Divisor Theorem: Exact Density Correction under Residue
Conditioning*, Draft v3.3, by Dan Hawkley (published as `thinkthoughts`).

- Version-pinned copy: `divisor.pdf` in this directory
  (sha256 `1d2e58ddaf9731f7a066ca9d0ec58bd8cf0c51633c0c03b7238ff69f60e5d671`).
- Public copy: https://antiviolence.ai/gdt.pdf. A mirror at
  https://goodmath.app/divisor.pdf serves the same file. Both were checked
  against the hash on 2026-11-06.

## Objective

Translate the theorem's exact hypotheses, admissibility split,
minimal period, count, density, and correction factor into Lean and
produce a machine-checkable certificate.

## Benchmark

The benchmark separates the theorem statements from their completed
proofs.

- `Challenge/GeneralDivisorTheorem.lean`
  imports Mathlib only and contains eight theorem proof holes
  expressed with `sorry`.

- `Solution/GeneralDivisorTheorem.lean`
  contains complete proofs of the eight theorem statements with no
  `sorry`.

The benchmark includes:

1. the empty case for inadmissible residue classes;
2. periodicity with period `Tmin = mR`;
3. exact minimality of `Tmin`;
4. the exact count `φ(R)` per period;
5. the exact count decomposition `|S(q·Tmin + s)| = q·φ(R) + |S(s)|`;
6. the correction-factor identity;
7. the packaged General Divisor Theorem; and
8. the identification of the project radical with Mathlib's radical.

## Verification

The challenge file compiles with the eight expected `sorry` warnings,
and the completed solution compiles with no `sorry`:

```bash
lake build Challenge Solution
```

The complete project also builds successfully:

```bash
lake build
```

Comparator, which ships with Lean 4.35 as `lake comparator`, checks the
solution against the challenge:

```bash
./verify.sh
```

A successful run shows that every compared Solution theorem proves the
Challenge statement, uses only `propext`, `Quot.sound` and
`Classical.choice`, and is accepted by Lean's kernel and by Lean's
bundled independent checkers.
