# General Divisor Theorem

Lean formalization and verification artifact for the General Divisor Theorem.

The theorem studies integers satisfying a residue condition together with coprimality to a modulus, and gives an exact dichotomy, minimal period, count per period, exact count formula, and correction factor.

For positive integers `N, m` and an integer `a`, write `d = rad(gcd(m, N))`, `R = rad(N)/d` and `T_min = mR`. If `gcd(a, d) > 1`, no `n` with `n ≡ a (mod m)` is coprime to `N`. If `gcd(a, d) = 1`, the indicator of `{n : n ≡ a (mod m), gcd(n, N) = 1}` has exact minimal period `T_min`, every window of length `T_min` contains exactly `φ(R)` such integers, and the exact density exceeds the naive independent prediction `φ(N)/(Nm)` by the factor `d/φ(d)`.

This is an exact, unified formulation of classical facts about reduced residues in arithmetic progressions, with the minimal period made explicit. The components are classical; no claim of mathematical priority is made. See [`docs/PALOMAR_LITERATURE.md`](docs/PALOMAR_LITERATURE.md).

## Theorem Source

The mathematical source is the paper *The General Divisor Theorem: Exact Density Correction under Residue Conditioning*, Draft v3.3, by Dan Hawkley (published as `thinkthoughts`). Its Theorem 3 (§2.2) is the formalized result.

* Version-pinned copy in this repository: [`General_Divisor_Theorem/divisor.pdf`](General_Divisor_Theorem/divisor.pdf)
  (sha256 `1d2e58ddaf9731f7a066ca9d0ec58bd8cf0c51633c0c03b7238ff69f60e5d671`)
* Public copy: https://antiviolence.ai/gdt.pdf (the same file; checked against the hash on 2026-11-06)

The repository copy is authoritative for this release.

## Lean Formalization

The Lean library uses the module directory:

* `GeneralDivisorTheorem/Basic.lean`

The top-level Lean module is:

* `GeneralDivisorTheorem.lean`

Build the formalization with:

```text
lake build
```

The project uses Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` (see `lean-toolchain` and `lake-manifest.json`).

## Repository Structure

The similarly named source and Lean directories serve different purposes:

```text
General_Divisor_Theorem/
```

contains the mathematical source materials for the theorem.

```text
GeneralDivisorTheorem/
```

contains the Lean library modules.

The root-level Lean files are top-level module entry points:

```text
GeneralDivisorTheorem.lean
Challenge.lean
Solution.lean
```

They import the corresponding Lean modules and are intentionally retained as part of the project structure.

## Formal Challenge

The repository contains an eight-theorem Challenge/Solution pair.

Challenge:

```text
Challenge/GeneralDivisorTheorem.lean
```

Solution:

```text
Solution/GeneralDivisorTheorem.lean
```

The Challenge imports Mathlib only. It restates the definitions of `GeneralDivisorTheorem/Basic.lean` verbatim, with docstrings, and gives the theorem statements with `sorry` proof placeholders. Comparator checks that the Challenge's definitions are identical to the Solution's.

The Solution proves the same eight statements with no `sorry`:

1. `gdt_empty`: inadmissible residues give an empty set
2. `gdt_periodic`: `T_min` is a period
3. `gdt_minimal_period`: every positive period is a multiple of `T_min`
4. `gdt_count_per_period`: every window of length `T_min` holds exactly `φ(R)` values
5. `gdt_density`: exact count `|S(q·T_min + s)| = q·φ(R) + |S(s)|`
6. `gdt_correction_factor`: `φ(R)·N·φ(d) = d·R·φ(N)`
7. `general_divisor_theorem`: Theorem 3 packaged (inadmissibility, periodicity, minimality, per-period count, correction identity)
8. `rad_eq_radical`: the project's `rad` equals Mathlib's `UniqueFactorizationMonoid.radical`

## Comparator Verification

The Palomar comparator specification is:

```text
comparator.json
```

`Comparator/general_divisor_theorem.json` is the earlier seven-theorem configuration, kept for reference.

The repository provides a one-command verification entry point:

```text
./verify.sh
```

The script builds the project and the Challenge/Solution pair, then runs `lake comparator --config comparator.json --paranoid`. `lake comparator` ships with Lean 4.35. It needs `bubblewrap` (`bwrap`) for its sandbox. With `--paranoid`, the solution is replayed through Lean's kernel and every checker bundled with Lean (Lean paranoid, lean4lean, nanoda, con-leche, con-ron).

A successful verification concludes with:

```text
Lean default kernel accepts the solution
Your solution is okay!
```

The permitted axioms are:

* `propext`
* `Quot.sound`
* `Classical.choice`

Options: `VERIFY_PARANOID=0` uses Lean's default kernel only. `COMPARATOR_CONFIG=<file>` selects another configuration. Setting `COMPARATOR_BIN` (with `COMPARATOR_LANDRUN` and `COMPARATOR_LEAN4EXPORT`) uses the older standalone Comparator.

## Dependencies

The project uses Mathlib with the Lean toolchain specified by the repository. Comparator verification uses the `lake comparator` bundled with that toolchain and requires `bubblewrap`.

## Verification Status

The General Divisor Theorem Lean library and completed Solution build successfully under Lean `v4.35.0-rc2`.

The eight-statement Challenge intentionally contains `sorry` proof placeholders. The corresponding Solution contains completed proofs for all eight statements.

`lake comparator --paranoid` accepts the pair. Each theorem depends only on `propext`, `Classical.choice` and `Quot.sound`. Lean's default and paranoid kernels, lean4lean, nanoda, con-leche and con-ron all accept the solution. Details are in [`docs/PALOMAR_READINESS.md`](docs/PALOMAR_READINESS.md).

Kernel verification establishes that the Lean statements are proved. The match between those statements and the paper was audited by an AI agent ([`docs/PALOMAR_READINESS.md`](docs/PALOMAR_READINESS.md) §3); no independent human review has been performed.

## Authorship and Provenance

* Mathematical specification and paper: Dan Hawkley (`thinkthoughts`).
* Lean formalization and maintenance: Dan Hawkley.
* AI assistance: the specification was developed under Dan Hawkley's direction, and AI tools assisted with Lean 4 implementation, proof construction, debugging, and verification. The resulting proofs were checked by Lean's kernel. Subsequent Palomar preparation and specification audits were performed with Claude Code.
* Repository template: the repository was initialized from Axiom Math's [ZetaZeros](https://github.com/AxiomMath/ZetaZeros) Challenge/Solution/Comparator template by Kenny Lau (its two commits begin this history). The GDT definitions, statements, and proofs were developed separately from that template's mathematical content. Axiom Math did not author or endorse this work.

Structured metadata is in [`formalization.yaml`](formalization.yaml).

## Related Formalizations and Collaboration

This repository is the standalone Lean formalization and verified Challenge/Solution artifact for the General Divisor Theorem.

Subsequent work developed the theorem in two additional directions.

### GAP integration

The repository

https://github.com/thinkthoughts/gap-lean4-port-gdt

integrates the GDT specification with the formally verified modular-residue machinery in Volkan Dağlı's `gap-lean4-port`.

That development proves and packages the admissibility dichotomy, exact period and minimal period, exact per-period count, density, specification-conformance identities, correction factor, concrete examples, and GAP-facing residue/unit statements.

Its leading specification remains the GDT mathematical source:

https://antiviolence.ai/gdt.pdf

### Related pCwOrM formalization

The GAP integration work led to a cross-repository collaboration with Volkan Dağlı ([@pCwOrM](https://github.com/pCwOrM)).

A ChatGPT-assisted implementation roadmap developed with Dan Hawkley was shared with Volkan. Volkan then led a separate GDT formalization based on the GDT specification:

https://github.com/pCwOrM/general-divisor-theorem

Zenodo concept DOI (resolves to the latest version):

https://doi.org/10.5281/zenodo.23316068

The collaboration continued there. That repository's `CONTRIBUTORS.md` credits Dan Hawkley with pull requests #1 and #2. Volkan's repository also includes `VolkanBridge.lean`, which connects his GDT API with the prime-support specification used in the GAP integration work.

The original GDT specification and the Lean development in this repository came first and were developed separately. The two repositories share no compared proofs.

Together, the repositories provide complementary verification paths:

```text
mathematical GDT specification
        ↓
thinkthoughts/general-divisor-theorem
        ↓
verified Challenge/Solution artifact

mathematical GDT specification
        ↓
thinkthoughts/gap-lean4-port-gdt
        ↓
verified GAP residue machinery
        ↕
VolkanBridge
        ↕
pCwOrM/general-divisor-theorem
```

The projects are related but intentionally remain distinct: this repository preserves the standalone theorem artifact, while the GAP fork and the pCwOrM repository provide integration and cross-repository validation.

## License

Apache-2.0. See [`LICENSE`](LICENSE).

## Release

The first release is:

```text
v1.0.0
```

It records the initial standalone formalization and verified Challenge/Solution artifact for the General Divisor Theorem.

Later cross-repository integrations and related formalizations are documented above. `v1.0.0` remains the reference release for the original seven-theorem artifact. The Palomar-preparation branch adds the Lean 4.35 toolchain, the Mathlib-only Challenge, the eighth theorem `rad_eq_radical`, and the metadata.
