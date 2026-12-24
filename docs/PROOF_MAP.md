# Proof map — corrected extremal DCS conjecture

Source: archived draft dated November 1, 2026, plus Hashimoto's [arXiv paper](https://arxiv.org/abs/2603.26043). The corrected target is for **nontrivial normalized systems** and admissible multiplicities; the trivially equal-modulus systems are not silently included.

| Draft stage | Lean target / status |
|---|---|
| §1 — normalized and nontrivial systems | `ExtremalDCS.NormalizedAt`, `Attainable` (definitions) |
| Divisibility of each modulus by the largest modulus | `NormalizedAt.modulus_dvd_top` reuses `DCS.modulus_dvd_max` from the pinned FinitenessDCS development |
| §1 — common prime for at most two prime factors | pending |
| §2 — universal 2–3 constructions, exact subset-sum criterion | pending |
| §2 — quadratic bound | arithmetic ingredients in `ExtremalDCS/Arithmetic.lean`; full link to the combinatorial construction pending |
| §§3–5 — linear and quadratic bounds, FK and rough-part reductions | pending |
| §§6–7 — projection certificates and forced moduli | pending; original exact-checking scripts and certificates missing |
| §8 — uncovered-set potential and rough part 25 | pending |
| Included `closure.tex` — forced-row closure and final theorem | **missing source**; pending |
| Corrected extremal DCS conjecture | `ExtremalDCS.ExtremalClaim` (a proposition, deliberately **not** a theorem or axiom) |

## Source recovery checklist

The recovered draft lists the following original artifacts. They must be recovered from the original research workspace or rebuilt as independently labeled new work. The first two are critical for reproducing the closing argument.

- [ ] `closure.tex`, referenced by the main TeX input
- [ ] `research/projection-certificates/` and other stored rational certificates
- [ ] `research/verify_proof.py`, `proof_verification_report.json`
- [ ] `compare_23.py`, `extrema_23.json`, `verify_results.py`
- [ ] `prime_layer_bounds.py`, `sharp_reduction.py`, `projection_constraints.py`
- [ ] `certify_small.py`, `certify_minimum.py`, `certify_forced_moduli.py`, `certify_structured.py`, `verify_closure.py`
- [ ] Check the cited literature and every translation of mathematical statements into Lean
- [ ] Verify the exact finite certificates with kernel-checked arithmetic; no oracle assumptions

## Formalization rules

Use the existing FinitenessDCS definitions pinned at commit `0aefda5108ac9c33c4a826fb29ec939df065f10d`. No `sorry`, `admit` or new axioms in the default verified target. Unproved claims are propositions, not theorem declarations. Use standard Lean kernel axioms only. CI must build the default library, and the final main theorem must undergo an axiom audit before any claim of complete formalization. A passing build of the initial lemmas does not prove the extremal conjecture.