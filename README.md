# Palomar package: lengths of all-odd Giuga sequences and Znám solutions modulo 8

**Statement.** An all-odd Giuga sequence of value v has length ≡ v + 1 (mod 8); an all-odd Znám solution has
length ≡ 0 (mod 8). This rules out odd Giuga lengths 14 and 22 (Borwein–Borwein–Borwein–Girgensohn 1996 left m = 14
open: "another approach is needed here") and odd Znám lengths 12 and 20.

**Prior art, read this first.** The same mod 8 count for **prime** factor sets is already proved:
- T. B. Hughes, *How Many Prime Factors Could a Counterexample to Giuga's Conjecture Have?*,
  [PALOMAR-2026-11-26-000006](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-26-000006), Proposition 14,
  by quadratic reciprocity;
- N. Mavrotheris, *Characteristic-Vector Congruences for Weak Primary Pseudoperfect and Giuga numbers*, Zenodo,
  August 2026, [doi:10.5281/zenodo.22085830](https://doi.org/10.5281/zenodo.22085830), by a lattice method.

The mod 4 versions are in BBBG (1996) and Brenton–Hill (1988, Prop. 15). What this package adds is the generalisation
to arbitrary pairwise-coprime odd terms, which may be composite, using Jacobi symbols in place of Legendre symbols.
That is the setting of Giuga *sequences*, and it is what settles BBBG's m = 14 question for them.

## Files

- `Challenge.lean`: the four statements, with `sorry`.
  - `OddLength.odd_giuga_card_mod_eight`: all terms odd and Σ 1/x − 1/∏x = v imply |S| ≡ v + 1 (mod 8).
  - `OddLength.odd_znam_card_mod_eight`: all terms odd and Σ 1/x + 1/∏x = 1 imply |S| ≡ 0 (mod 8).
  - `OddLength.odd_giuga_card_ne_14_22`, `OddLength.odd_znam_card_ne_12_20`: the corollaries.
- `Solution.lean`: a self-contained proof (Mathlib only). Axioms: `propext`, `Classical.choice`, `Quot.sound`. No
  `sorry`, no `native_decide`.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata (formalization.yaml v0.4).

Both Lean files are `module` files. Neither pairwise coprimality nor 1 < x is assumed: coprimality follows from the
equation, and the conclusions hold even if 1 is a term.

Build: `lake exe cache get && lake build` (Lean 4 v4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`).
The build takes well under a minute once Mathlib is cached.

## Proof in two steps

1. **Jacobi step.** The equation gives ∏_{y ≠ x} y ≡ ±1 (mod x) for every term x (+1 for Giuga, −1 for Znám), which
   also makes the terms pairwise coprime. Multiplying the Jacobi symbols (y/x) over all ordered pairs and using
   reciprocity pairwise shows that the number a of terms ≡ 3 (mod 4) is ≡ 0 or 1 (mod 4) for Giuga, and ≡ 0 or 3
   (mod 4) for Znám.
2. **Mod 8 step.** Since x⁻¹ ≡ x (mod 8) for odd x, the equation modulo 8 gives |S| ≡ v + 2a + (−1)^a (Giuga) and
   |S| ≡ 1 − (−1)^a + 2a (Znám). Step 1 then fixes the residue.

The known examples fit: an all-odd Giuga sequence of value 1 with 26 terms and all-odd Znám solutions with 24 terms
([unit-fraction-solutions](https://github.com/duggiephresh/unit-fraction-solutions), Palomar entries
PALOMAR-2026-11-26-000045 and PALOMAR-2026-11-27-000035).

## Credit

The proof and the Lean code were produced by AI agents (Claude, Anthropic) in a project run by Doug Phillips, who set
the goals and directed the work but did not independently verify the mathematics. Correctness rests on Lean's kernel.
No human mathematician has reviewed this work. Corrections and missed prior art are welcome: open an issue.

## License

Apache License 2.0 (`LICENSE`).
