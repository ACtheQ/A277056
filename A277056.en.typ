#set document(author: ("Zhao CT", "ChatGPT"), title: "The Least Multiplier Making All Sufficiently Long Repunits Pandigital in Even Bases")
#set page(paper:"a4",margin:(x:26mm,y:23mm),numbering:"1")
#set text(lang:"en",font:"Libertinus Serif",size:11.5pt)
#set par(justify:true,leading:0.7em,spacing:0.8em)
#show heading.where(level:1): it => align(center,text(hyphenate:false,size:18pt,weight:"bold",it.body))
#show heading.where(level:2): set text(size:14pt)
= The Least Multiplier Making All Sufficiently Long Repunits Pandigital in Even Bases
<the-least-multiplier-making-all-sufficiently-long-repunits-pandigital-in-even-bases>
#align(center,text(size:13pt)[Zhao CT and ChatGPT])

#strong[Abstract.] For every even base $b = 2 m gt.eq 6$, we prove the formula conjectured in OEIS A277056 for the least positive integer that makes every sufficiently long repunit pandigital under multiplication. The extremal multiplier comes from the smallest $m$-digit integer with distinct digits. To prove minimality, we track the borrows in a subtraction and reduce the digit coverage condition to a permutation of the $b$ digits.

== 1. The theorem
<the-theorem>
A positive integer is #emph[pandigital] in base $b$ if its standard base-$b$ expansion contains every digit from $0$ to $b - 1$ at least once. Write $R_L = \( b^L - 1 \) \/ \( b - 1 \)$ for $L gt.eq 0$. For $L > 0$, this is the repunit with $L$ digits. Call a positive integer $k$ #emph[admissible] if there exists an integer $N gt.eq 1$ such that $k R_L$ is pandigital for every $L gt.eq N$.

#strong[Theorem 1.] Let $b = 2 m$ with $m gt.eq 3$ an integer. The least admissible multiplier is

$ K = \( b - 2 \) b^(m - 1) + b^(m - 2) + frac(b^m - 1, b - 1) + \( m - 1 \) . $

For this multiplier, every $L gt.eq m$ suffices.

This proves the even-base conjecture of Zabolotskiy and Alkan \[1\]. In base ten, for example, $92115 times 11111 = 1023489765$. The first five digits are distinct, and each digit in the second half complements its counterpart in the first half to nine.

== 2. Construction
<construction>
Let $Q$ be the integer whose base-$b$ expansion is the digit list $\( 1 \, 0 \, 2 \, 3 \, dots.h \, m - 1 \)$. Each entry denotes a single digit. We first prove that the minimum is $K_0 = \( b - 1 \) \( Q + 1 \)$, then evaluate this expression. For $L gt.eq m$,

$ K_0 R_L = Q b^L + \( b^L - 1 - Q \) . $

The last $L$ digits are obtained by padding $Q$ on the left with zeros to length $L$ and replacing each digit $x$ by $b - 1 - x$. The initial block $Q$ supplies all digits below $m$, and the final block supplies all digits from $m$ to $2 m - 1$. Thus $K_0$ is admissible.

#pagebreak()
== 3. A necessary condition for digit coverage
<a-necessary-condition-for-digit-coverage>
Suppose that $k < K_0$ is admissible. Dividing $k - 1$ by $b - 1$ gives

$ k = \( b - 1 \) q + r \, #h(2em) 1 lt.eq r lt.eq b - 1 \, #h(2em) 0 lt.eq q lt.eq Q . $

Choose any positive $t$ with $q < b^t$. Write $q$ as a block $X$ of $t$ digits, allowing leading zeros. Subtract $X$ from $t$ copies of $r$, retaining the low $t$ digits as a block $D$. Let $c$ denote the final borrow. In each column, if $x$ and $y$ are the corresponding digits of $X$ and $D$, and $i \, e in { 0 \, 1 }$ are the incoming and outgoing borrows, then

$ x + y + i = r + b e . $

The units column has $i = 0$. Since $r gt.eq 1$, the next digit to the left of the block absorbs $c$. For sufficiently large $L = t + 1 + j$ with $j gt.eq 1$, the identity $k R_L = q b^L + r R_L - q$ therefore gives the digit blocks

$ X quad underbrace(r dots.h.c r, j) quad \( r - c \) quad D . $

Padding on the left cannot remove a digit. Collapsing the repeated copies of $r$ to one, we conclude that the list $\( X \, r \, r - c \, D \)$ contains all $b$ digits. Whenever a covering list has exactly $b$ entries, each digit occurs exactly once.

== 4. The quotient has at least m digits
<the-quotient-has-at-least-m-digits>
If $q < b^(m - 1)$, take $t = m - 1$. The list above has $2 t + 2 = b$ entries. Hence its entries are distinct, so $c = 1$.

If $r gt.eq 2$, zero must occur in $X$ or $D$. In that column the other digit plus $i$ is at most $b$, so the column equation rules out $e = 1$. The other digit is therefore $r$ or $r - 1$, duplicating one of the two middle entries.

If $r = 1$, the middle entries are $1$ and $0$. Every digit of $X$ and $D$ is at least $2$, so every column borrows. The two digits in the units column sum to $b + 1$, and those in each other column sum to $b$. Including the middle entries gives a total of $b \( m - 1 \) + 2$. A permutation of the digits has sum $b \( b - 1 \) \/ 2 = m \( b - 1 \)$. Equality would force $m = 2$, a contradiction. Thus $q gt.eq b^(m - 1)$.

#pagebreak()
== 5. The critical length
<the-critical-length>
Now $b^(m - 1) lt.eq q lt.eq Q$, so $q$ has exactly $m$ digits and begins with $1 \, 0$. Take $t = m$ and write $X = \( 1 \, 0 \, U \)$. Subtraction on the last $m - 2$ columns produces a block $T$ and a borrow $i$. The next column gives $r - i gt.eq 0$ without borrowing, and the first column gives $r - 1$. Thus $c = 0$ and $D = \( r - 1 \, r - i \, T \)$.

The two middle entries in the covering list coincide, and $r - i$ is either $r$ or $r - 1$. Removing one middle entry and the entry $r - i$ leaves the covering list

$ \( X \, r \, r - 1 \, T \) . $

It has exactly $m + 2 + \( m - 2 \) = b$ entries. In particular, the digits of $X$ are distinct. The smallest $m$-digit integer with distinct digits is $Q$: the first digit must be positive, and choosing the least unused digit at every subsequent position minimizes the expansion in lexicographic order. Since $q lt.eq Q$, we obtain $q = Q$.

The separate entry $r$ cannot occur in $Q$, so $r gt.eq m$. Every digit of $Q$ is then smaller than $r$. Starting at the units column, no subtraction requires a borrow, and every digit of the product is at most $r$. The presence of $b - 1$ forces $r = b - 1$. Hence $k = \( b - 1 \) \( Q + 1 \) = K_0$, contradicting $k < K_0$.

== 6. Evaluation of the minimum
<evaluation-of-the-minimum>
Let $F \( a \, n \)$ be the value of the digit block $\( a \, a + 1 \, dots.h \, a + n - 1 \)$ for nonnegative integers $a \, n$ with $a + n lt.eq b$, and set $F \( a \, 0 \) = 0$. Induction using $F \( a \, n + 1 \) = a b^n + F \( a + 1 \, n \)$ and $R_(n + 1) = b^n + R_n$ gives

$ \( b - 1 \) F \( a \, n \) + a + n = a b^n + R_n . $

Substitution of $Q = b^(m - 1) + F \( 2 \, m - 2 \)$ yields

$ K_0 = \( b - 1 \) b^(m - 1) + 2 b^(m - 2) + R_(m - 2) + b - 1 - m . $

Since $b = 2 m$ and $R_m = b^(m - 1) + b^(m - 2) + R_(m - 2)$, this is precisely $K$, completing the proof.

#strong[Formal verification.] The accompanying file A277056.lean proves the minimum in theorem A277056.A277056\_even using Lean 4.27.0 and its standard library. The proof of the upper bound takes $N = m$.

#strong[Contributions.] Zhao CT directed the investigation. ChatGPT, an AI system, developed the proof, produced the Lean formalization and drafted the manuscript.

== Reference
<reference>
\[1\] A. Zabolotskiy and A. Alkan. Least k such that any sufficiently long repunit multiplied by k is a pandigital number in numerical base n.~#emph[The On-Line Encyclopedia of Integer Sequences];, A277056, 26 September 2016. #link("https://oeis.org/A277056");.


