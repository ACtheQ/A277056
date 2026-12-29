# A277056 · Pandigital multiples of repunits

[English paper (PDF)](A277056.en.pdf) · [中文论文 (PDF)](A277056.pdf) · [Lean proof](A277056.lean) · [Verification log](verification.txt)

**Zhao CT and ChatGPT**

This repository contains a proof of the even-base conjecture in [OEIS A277056](https://oeis.org/A277056). For an even base $b=2m$ with $m≥3$, let $R_L=(b^L-1)/(b-1)$. The least positive integer $k$ for which $kR_L$ contains every base-$b$ digit for all sufficiently large $L$ is

$$
(b-2)b^{m-1}+b^{m-2}+\frac{b^m-1}{b-1}+(m-1).
$$

For this multiplier, every length $L≥m$ works. In decimal, $92115 × 11111 = 1023489765$.

## Check the proof

With Lean 4.27.0 installed, run from the repository root:

~~~sh
lean -DwarningAsError=true A277056.lean
~~~

The file imports only Std. The final axiom check for `A277056.A277056_even` lists propext, Classical.choice and Quot.sound.

## Manuscript sources

- English: [Markdown](Proof.en.md) · [Typst](A277056.en.typ)
- 中文： [自然语言证明](Proof.zh.md) · [Typst 排版源文件](A277056.typ)

Zhao CT directed the investigation. ChatGPT developed the proof, produced the Lean formalization and drafted the manuscript. The Lean check verifies the formal statement. It does not establish publication priority or peer review.
