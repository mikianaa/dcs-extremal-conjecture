# Extremal disjoint covering systems

A public research and Lean 4 formalization project for the **corrected extremal DCS conjecture** arising from Yu Hashimoto, [*Finiteness of Disjoint Covering Systems with Precisely One Repeated Modulus*, §4](https://arxiv.org/abs/2603.26043), Conjecture 4.2.

**Work in progress — not a verified solution or a publication claim.** The archived November 1, 2026 computer-assisted proof draft reports a resolution for admissible multiplicities in the normalized, nontrivial setting. Its final closure section and computational dependencies must be recovered and independently verified; the author is still digesting the argument. Do not cite this repository as an independently established proof.

## Mathematical target

Take a finite disjoint partition of the integers by residue classes with moduli at least three, with the largest modulus `n` repeated exactly `m ≥ 2` times and all other moduli distinct. Require a proper modulus smaller than `n` (nontriviality). For every `m` for which such a system exists, the corrected conjecture asserts that the largest attainable `n` is attained at a system with `n = 2^a 3^b` for natural exponents `a,b`.

## Repository layout

- `paper/archive/2026-11-01-main.tex`: recovered historical manuscript, preserved as a draft. It refers to a missing `closure.tex` and verification scripts/certificates; it is not currently a self-contained TeX build.
- `lean/`: formalization of definitions, elementary reductions, and a statement of the target (not a proof of it).
- `docs/PROOF_MAP.md`: source-to-Lean map and the outstanding dependencies.

## AI disclosure

The archived proof draft was generated with OpenAI Codex under the author's direction. The new repository, Lean code, and verification scaffolding are AI-assisted. Human mathematical review and independently reproducible verification are pending. The original paper and its assumptions are distinct from the draft extremal theorem. No priority claim is made here.

The draft and code are provided for review; licensing will be settled by the author.