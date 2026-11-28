module

public import Mathlib

/-!
# Lengths of all-odd Giuga sequences and all-odd Znám solutions, modulo 8

A **Giuga sequence of value `v`** (Borwein–Borwein–Borwein–Girgensohn, *Amer. Math. Monthly* 103 (1996)) is a finite
set `S` of integers with `∑_{x ∈ S} 1/x − 1/∏_{x ∈ S} x = v`. A **Znám solution** (in the sense of Brenton–Hill,
*Pacific J. Math.* 133 (1988)) is a finite set `S` with `∑_{x ∈ S} 1/x + 1/∏_{x ∈ S} x = 1`.

BBBG show that if all terms of a Giuga sequence are odd then `|S| − v ≡ 1 (mod 4)`; they rule out lengths
2, 6, 10 for value 1 and write of length 14: "there are just too many initial segments to check; another approach is
needed here". Brenton–Hill (Prop. 15, case 3, and Application 16(a)) show that an all-odd Znám solution has
length `≡ 0 (mod 4)` and at least 12 terms.

The statements below sharpen both to mod 8:

* an all-odd Giuga sequence of value `v` has `|S| ≡ v + 1 (mod 8)`;
* an all-odd Znám solution has `|S| ≡ 0 (mod 8)`;

so odd Giuga sequences of value 1 cannot have 14 or 22 terms, and odd Znám solutions cannot have 12 or 20 terms.

**Related work.** For the distinct prime factors of a single squarefree number (odd Giuga numbers and odd weak primary
pseudoperfect numbers) the same mod 8 count was proved earlier by T. B. Hughes (PALOMAR-2026-11-26-000006,
Proposition 14) and by N. Mavrotheris (Zenodo, doi:10.5281/zenodo.22085830, August 2026). The statements here allow
arbitrary odd terms, which may be composite; that is the setting of Giuga *sequences*.

## Encoding

* `S : Finset ℕ`, so the terms are distinct natural numbers; "all odd" is `∀ x ∈ S, Odd x`.
* The equations are stated in `ℚ`. Neither pairwise coprimality nor `1 < x` is assumed: coprimality follows from the
  equation, and the conclusions hold without excluding the term `1`. (So these are slightly stronger than the
  statements for Giuga sequences and Znám solutions in the usual sense, which require terms `> 1`.)
-/

@[expose] public section

namespace OddLength

/-- **All-odd Giuga sequences.** If every term of `S` is odd and `∑ 1/x − 1/∏ x = v`, then `|S| ≡ v + 1 (mod 8)`. -/
theorem odd_giuga_card_mod_eight (S : Finset ℕ) (v : ℕ) (hodd : ∀ x ∈ S, Odd x)
    (hG : (∑ x ∈ S, (x : ℚ)⁻¹) - (∏ x ∈ S, (x : ℚ))⁻¹ = v) :
    S.card % 8 = (v + 1) % 8 := by
  sorry

/-- **All-odd Znám solutions.** If every term of `S` is odd and `∑ 1/x + 1/∏ x = 1`, then `|S| ≡ 0 (mod 8)`. -/
theorem odd_znam_card_mod_eight (S : Finset ℕ) (hodd : ∀ x ∈ S, Odd x)
    (hZ : (∑ x ∈ S, (x : ℚ)⁻¹) + (∏ x ∈ S, (x : ℚ))⁻¹ = 1) :
    S.card % 8 = 0 := by
  sorry

/-- No all-odd Giuga sequence of value 1 has 14 or 22 terms (BBBG 1996 left length 14 open). -/
theorem odd_giuga_card_ne_14_22 (S : Finset ℕ) (hodd : ∀ x ∈ S, Odd x)
    (hG : (∑ x ∈ S, (x : ℚ)⁻¹) - (∏ x ∈ S, (x : ℚ))⁻¹ = 1) :
    S.card ≠ 14 ∧ S.card ≠ 22 := by
  sorry

/-- No all-odd Znám solution has 12 or 20 terms. -/
theorem odd_znam_card_ne_12_20 (S : Finset ℕ) (hodd : ∀ x ∈ S, Odd x)
    (hZ : (∑ x ∈ S, (x : ℚ)⁻¹) + (∏ x ∈ S, (x : ℚ))⁻¹ = 1) :
    S.card ≠ 12 ∧ S.card ≠ 20 := by
  sorry

end OddLength

end
