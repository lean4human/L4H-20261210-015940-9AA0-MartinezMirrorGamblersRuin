# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Martinez’s Conjecture 5.1 on the Mirror-Step Gambler’s Ruin Limit

## Original statement

    Fix a real number $p$ with $0<p<1$. For each integer $N\ge 2$, consider a particle on the integer interval $\{0,1,\ldots,N\}$, absorbed upon reaching $0$ or $N$. From an interior point $x$, it moves to $x-1$ with probability $(1-p)/2$, to $x+1$ with probability $p$, or to $N-x$ by a mirror step with probability $(1-p)/2$. Let $f_N^{(p)}(x)$ denote its probability of reaching $N$ before $0$. Martinez’s Conjecture 5.1 asserts that, starting at $x=1$, for every such $p$,
    
    $$\lim_{N\to\infty} f_N^{(p)}(1)=\frac{\sqrt{(p+1)(1-3p+4p^2)}-(1-2p)(p+1)}{2p(p+1)}.$$

## Source or original work

    Lucy Martinez, A symbolic computational approach to the generalized gambler’s ruin problem in one and two dimensions, arXiv:2412.07667v1, 10 December 2024. §5, Future Work, Conjecture 5.1, printed and PDF p. 16. The defining absorption model is in §4, p. 11, opening paragraph and §4.1, equation (15). Conjecture 5.1 assigns p to the rightward step.

## Definitions and assumptions

    The endpoint values are $f_N^{(p)}(0)=0$ and $f_N^{(p)}(N)=1$. The first-step recurrence for each integer $0<x<N$ is
    
    $$f_N^{(p)}(x)=\frac{1-p}{2}f_N^{(p)}(x-1)+p f_N^{(p)}(x+1)+\frac{1-p}{2}f_N^{(p)}(N-x).$$
    
    The finite boundary problem determines the winning probability on $0,\ldots,N$. In Lean, quantify over every real-valued family satisfying these boundary values and recurrence for all natural $N\ge 2$. Values outside the interval are unrestricted, and the limit is taken along natural numbers $N\to\infty$ with $p$ fixed. Coincident destinations contribute the sum of their transition probabilities.
