// Set document properties.
#set page(paper: "us-letter")
#set text(size: 12pt, font: "New Computer Modern", weight: 500) // Larger font.
#set text(hyphenate: false) // Prevent all automatic line breaks.
#set heading(numbering: "1.")
#set math.equation(numbering: "(1)", supplement: [equation]) // Default reference is "equation".

#show "p-series": it => box(it) // Prohibit line breaks in this term.
#show math.equation.where(block: false): box // Prohibit line breaks for inline math.

// #show math.equation.where(block: true): set align(left)

// Notes
/*
There are 3 core modes: markup (content surrounded by [ ]), code (content preceded by #), and math (content surrounded by $ $).
Markup is the default mode but you can explicitly enter markup mode by surrounding the content with square brackets.

If a math expression inside the $ $ delimiters is surrounded by spaces then the expression is typeset in display (block) mode.
Otherwise, the expression is typeset in line mode.

In code mode, curly braces are used to define a code block.

Code that needs to access contextual data, such as heading numbers, page numbers, equation numbers, etc, must run inside a context aware
expression or code block introduced by the #context keyword. This requirement appears to be due to some kind of implementation detail.

The @preview namespace on the import statement refers to the namespace for community contributed packages.

Labels are enclosed in angle brackets, e.g. <sec:my_section>, and referenced using the @ notation, e.g. @sec:my_section.

The show statement works like a CSS rule with a selector followed by styling.
The show keyword followed by a selector and style are called a show rule.
A show rule with a blank selector applies the styling every element in the document from the point of invocation.
When a function is used as a show rule style, it is applied to each matching element, in a manner analogous to the visitor pattern.

The let statement allows you to introduce a variable and assign a value to it or define a function.

Content may be placed in square brackets following a function call. This construct is called a trailing content block.

The argument spreading operator .. converts an array to a sequence of positional arguments.
Functions like table and grid take data as a sequence of positional arguments rather than an array.

*/

// Imports
#import "util.typ":*
#import "@preview/theorion:0.3.3":*
#import emoji:face
#import "@preview/cetz:0.5.3"

// Apply the show-theorion function to all elements in the document.
#show : show-theorion

// Title
#v(1in)
#let title = [A friendly guide to Taylor's theorem]
#align(center, text(18pt)[#title])
#v(0.5in)

// My ORCID link
#let orcid = link("https://orcid.org/0009-0004-8349-6212")[
    #box(image("ORCID-iD_icon_32x32.png", width: 10pt))
]

// Author
#let author = [David Elliman] + [#orcid]
#align(center, text(14pt)[#author])

// Publication date
#align(center, text(14pt)[June 2026])
#v(0.5in)

// #align(horizon, heading(numbering: none)[Abstract])

// Style the abstract heading.
#show <sec:abstract>: set heading(numbering: none)
#show <sec:abstract>: set align(center)


= Abstract <sec:abstract>

Work in progress!\
Taylor's theorem is one of the most important in all of mathematics and truly understanding it means that you have achieved
a significant level of _mathematical maturity_, but it can be challenging to find an explanation of the theorem in plain language.
Taylor's theorem has enormous practical value.
In fact, it is Taylor's theorem that provides the underlying algorithm that your
calculator uses to almost instantly compute the values of functions such as sine, cosine, and the exponential function ($e^x$).
In this paper, I'll present a somewhat informal account of what Taylor's theorem actually is, and why it's so useful. 
I've tried to adopt a conversational tone throughout in an attempt to make the ideas as accessible as possible.
Also, I love feedback, so if you think I've made a mistake or that something could be improved, shoot me an email.
On our journey to understanding Taylor's theorem we'll take a look a prerequisite objects such as
polynomials, power series, Taylor polynomials, and the Taylor series.
We'll conclude with a look at how Taylor's theorem is used to define the sine function from scratch, mathematically rather than
geometrically.
One conceptual mistake people sometimes make about Taylor's theorem is they think it's all about the Taylor series,
so it may surprise you to learn that there's no Taylor series in Taylor's theorem.
Sure the theorem is related to the Taylor series and we'll discuss how later in the paper.
In reality, Taylor's theorem is more about approximating functions, particularly transcendental functions,
and measuring how good or bad the approximation is over a given interval.
If you're intrigued by this idea, grab a coffee and read on.

#pagebreak()

// Start page numbering on page 2.
#set page(numbering: "1")

// Contents if I need it later.
// #outline()


= Introduction <sec:introduction>

What will you need to understand this paper?
Well, you'll need to be familiar with the real numbers, have a good grasp of what a function is
and know a couple of different types of functions,
like real-valued functions over the reals (aka real functions) and functions over the natural numbers.
You'll also need a basic understanding of calculus, at least to the point where you know what a derivative is and what an integral is.
It would be helpful if you've solved a quadratic equation or two.
Also, you should know a little bit about sets, subsets, and power sets, at least what they are.
First-year college mathematics or highschool AP calculus should be more than enough preparation.

When writing an _accessible_ paper on a topic it's hard to know how far back to go explaining the basic principles.
Too much of this can result in endless backtracking causing the main topic of the paper to become lost in a sea of basic ideas,
but too little risks not setting the stage sufficiently to allow the reader to understand the core ideas with ease.

In this paper, I'll try to strike a balance by briefly laying out some basic mathematical ideas that can be covered in just a page or two,
without presenting an entire treatise on predicate logic and the foundations of mathematics.

Also, it's difficult to perfectly sequence concepts pedagogically, so you may encounter a term that has not yet been fully discussed.
For that reason, you may want to read each section twice so that all the concepts are fully defined and fresh on your second reading.
I've tried to keep each section as self-contained as possible.


= Mathematical preliminaries <sec:preliminaries>

Let's begin with a lightning tour of some essential mathematical concepts.
In this section, there'll be a lot of statements like _there are only two of blah_ or _there is only one something or other_.
You can think of statements like these as _intellectual handholds_ that you can literally, no metaphorically
#text(emoji.face.smile.slight, 8pt),
grab on to as you scale the heights of the mathematical edifice.
They express ideas that you can _take to the bank_; that you can always count on.

Also, you should know that mathematics is mostly written in informal but highly stylized, natural language,
but for each piece of informal language there is a formal counterpart that sometimes looks a bit like computer code
(especially the way I write it).
I'll introduce the formal notation first because it is more precise and is often easier to follow.

By the way, we should talk about that word "formal", and another word "rigor". These come up in mathematical texts all the time.
When I was learning math as a teenager (a long time ago), I imagined that the phrase "formal mathematics" meant that you were supposed to 
wear a tux, or at least a tweed jacket and a tie, and scowl at people over a pair of reading glasses for not being formal enough.
Of course that's not what _formal_ means in mathematics at all. It simply means that the mathematics is expressed in a language
that has a _particular form_, whether that is the standard stylized language of most textbooks on the subject or the language of formal
logic.
As for rigor, I used to think that this meant that doing math was _arduous_ and involved a lot of _hard work_.
Nope! Wrong again! Rigor simply means that no step is missed out or _hand-waved_ over in the process of deriving a formula.
Now it's fair to say that some authors do leave out steps
that they consider _elementary_ or _trivial_, but by and large in a _rigorous mathematical proof_ all of the steps of the argument
will be stated explicitly. Many authors will say that if you have _mathematical maturity_ then you can intuit any missing elementary steps.
Having mathematical maturity means you have been exposed to a lot of math.


== Mathematical objects <ssec:objects>

If you asked a random person on the street or in Walmart, say, what is mathematics all about, they'd probably say
something like it's all about numbers and calculating things.
In fact, mathematics is all about _objects_, specifically _mathematical objects_.
These objects include numbers of course, but there are many other kinds of objects that are not numbers.
For example, here are some mathematical objects:
natural numbers, real numbers, functions, vectors, matrices, perfectoid spaces, and on and on.

When you are writing mathematics, your mathematical objects must be introduced into your paper via a official _declaration_ at some point
before you start making statements about them.
That said, for many ordinary objects, like say the real numbers, the declaration is understood to be elsewhere, outside your paper.
For example, if you write a paper in which you prove something about the real numbers, you don't have to declare the set of
real numbers inside your paper. They are assumed to be _predefined_ somewhere else, _in the literature_.
However, if you introduce some new object of your own invention, then you do have to declare it within your paper.
Let's say you want to introduce some special integer, call it $n$, that you want to talk about in your paper.
The notation to do that is like this:

$ n:ZZ; $

The declaration tells you two things: the name of the object, $n$ in this case, and its type, $ZZ$ here.
You are free to use any symbol for the name of an object, even a smiley face if you like.

If you want to introduce a real function, say $f$, here's how you would do that:

$ f:RR -> RR; $

The arrow is the function constructor that indicates a function is being declared.

Lastly, let's say you want to introduce some set of integers. Let's call it $S$. Here's how you would do that:

$ S:"type" ZZ; $

This one says $S$ is one element of the power set of the integers, and therefore $S$ is a _subset_ of the integers, which, by the way,
could be the entire set of integers or it could even be the empty set.

In each case, the symbol to the left of the colon is the name we're introducing, the _handle_ if you will, that references the object.
The symbol(s) to the right of the colon are the _type_ of the object being declared.
The whole declaration statement is terminated by a semicolon.

Now in most mathematical textbooks you won't see declarations written in such a formal, almost code like way.
Instead, the objects will be introduced using that stylized mathematical language I mentioned earlier.
For our three objects, the declarations would be written something like: "let $n$ be an integer", "let $f$ be a real function",
and "let $S$ be a set of integers".

Incidentally, programmers are very used to this idea of declaring objects before using them.
Back in the day, programming languages required that you declare every single object before use, but these days many programming languages
figure out, or _infer_, the declaration for you based on the context in which the object is used.
Here are our declarations as they might appear in the C programming language.

```c

// Let n be an integer.
int n;

// Let f be a real function.
// Floating point numbers in any programming language approximate
// the real numbers.
float f(float x)
{
    return x*x;
}

// Let S be a set of integers.
// Note: this is an array so we'd need more code to make it work like an
// actual mathematical set.
int S[] = {-3,-2,-1,0,1,2,3}

```

The declaration statement associates every object with a type, but why is that? Why do we need a type on every object?
Well, it's really an _apples to apples_ thing. The type is like a little _tag_, or a _label_, that stays with the object
throughout your paper.
Its purpose is to prevent you from comparing one object to a totally different kind of object.
In other words, the type is used to stop you from comparing _apples to oranges_.
In mathematics, mixing different kinds of objects inappropriately in a statement can lead to a _paradox_.
For example, you wouldn't want to say that a natural number is equal to a matrix, or that a real number is a member of a set of vectors.
Paradoxes are bad; they turn your conclusions into nonsense.
One famous paradox was discovered by Bertrand Russell in 1901.
It is known as _Russell's paradox_ and there's even a translation of it written in everyday language known as the _Barber Paradox_.

In programming languages too we use types on objects (well, except in Python),
and there's usually a type system built into the compiler that checks that every statement is correct from a types perspective.
In programming we don't get paradoxes; we get bugs.
In fact, arguably the second most important milestone in computer science, after Turing's seminal 1936 paper,
was the introduction of types into programming languages (starting with the typed lambda calculus).
A famous and very expensive bug due to a type mismatch occurred in NASA's Mars Climate Orbiter, which burned up in the Martian
atmosphere after the software calculated the wrong orbital trajectory
because one component of the software used metric units while another used imperial units.

Ok, so we have introduced the names of the objects we want to talk about, but where do these objects live exactly?
Do they even really exist?
Well, some suggest that they might exist in realm called the _Platonic Universe_, a place where perfect abstract forms exist.
I don't know if I'd go that far,
but the objects do of course exist in your imagination and the shared imaginations of several people studying the same topic in mathematics.
Also, if you're modelling mathematical objects inside a computer program, then they exist in the computer's memory,
on the stack or somewhere in the heap.
In some sense, mathematical objects exist in the same way that talking lions or unicorns exist in a fantasy novel.

Now here comes another one of those _intellectual handholds_.
There are #underline[only two kinds of basic mathematical objects], sets and functions.
The myriad of other mathematical objects are built out of just these two kinds of basic object.
This situation is kind of like if you ordered a box of toy construction blocks, say Lego, from Amazon.
The box arrives and the pictures on the outside show all of the things you can build, spaceships, planes, cars, and so on,
but when you open the box you find that there are only two kinds of block inside. What? You are confused.
But as you start to play with the blocks, you find that you can indeed build all of those things from just the basic blocks in the set.
Cool! That's how mathematics works. You can build everything from sets and functions.

Sets are collections of things of the same type.
Functions are like machines that take in one or more objects, each of a specific type, and spit out a single object of some type.
For example, a function could take in a real number and spit out another real number.
You'll often see functions written something like this: $f(x) = x^2$.
In this example, the _machine_ takes in a number we're labeling $x$, squares it, and returns the square of the input.
Another way to think about functions is like a _mapping_ or _correspondence_ from one or more objects to another object.
In the previous example, every number is mapped to its square.
The process of _feeding_ an object to a function and getting back a result is called _applying_ the function in mathematics.
In computer science, the same process is called _calling_ the function.
The object that gets fed into the function is called the _argument_.
The notation, for example, $f(2)$ means apply the function $f$ to the argument 2, and the result is of course 4.
A function can take several arguments. For example, $g(x,y) = (x+y)^2$ takes two arguments and we can apply it like this:
$g(2,3) = 25$.

If you feed in a particular object to a function more than once it will always give you back the same output object every time.
In the $x^2$ example, if I feed in 2 I'll #underline[always] get back 4 and never some random result like 16.
For this reason, I like to think of functions as capturing the idea of _determinism_.
For a given input, a function will deterministically give you the same result every time.
If you're wondering how we deal with _non-determinism_, i.e. randomness, in mathematics, well, we use functions
called _probability distributions_ to describe the range and frequency of random events.
In a way, we use _deterministic objects_ to model _indeterminism_. That's pretty wild!

But if a set is a collection of things what about the elements inside the a set?
Aren't they some kind of atomic object with no internal structure?
Well yes and no. Some accounts of mathematics include a third kind of basic object called a _urelement_ that is indeed an atomic
object with no internal structure. However, if you think about it, you could use either a function or a set as a urelement as long
as you commit to not talking about its internal structure, and that's exactly what we'll do here.
We can think of our simple set elements as being either sets or functions, but we're not going to say which and we're not going
to talk about their set or function properties.


== Mathematical statements <ssec:statements>

In everyday English, there are three kinds of sentences:

- Interrogative which ask a question
- Imperative which give an instruction or a command
- Declarative which simply assert something is true

That last one, the _declarative sentence_, is the kind of sentence that we mostly work with in mathematics,
and it has a parallel in mathematics called the _mathematical statement_.
In English, declarative sentences can be either true or false.
For example, I can say that "the sky is blue", but you can look up and perhaps see that the sky is in fact grey.
Similarly, a mathematical statement is either true or false.
For example, $2+2=4$ is true but $2+2=5$ is false. And just like declarative sentences,
it's up to you to decide whether a given mathematical statement is true or false.
In fact, mathematics is unconcerned with the truth or falsity of statements - it only cares about relationships between the statements.
Notice that declarative sentences always say something about one or more objects, either real or imaginary.
For example, an instruction manual may say something, hopefully true, about your washing machine,
whereas a fantasy novel may say something true or false about
humans, centaurs, and unicorns.

Mathematical statements are the same way, with one very small exception that we'll point out next.

It may surprise you to learn that there are only #underline[two kinds] of fundamental, _non-trivial_, mathematical statements.
There are equality statements, again like $2+2=4$ and $2+2=5$, and there are set membership statements, like $2 in NN$, which tells
you that the number 2 is a member of the set of natural numbers.
Both of these kinds of statements say something true or false about mathematical objects.
There are also a couple of _trivial_ fundamental statements, *true* and *false*.
These are useful in certain technical scenarios inside mathematical proofs, but we won't be using them in this paper.
They're labeled _trivial_ because they _don't_ actually say anything about mathematical objects.

Now you may be wondering how can it be that all of mathematics rests on these four kinds of statement?
How can we possibly state all of the theorems, properties, and axioms of mathematics using just these four types of primitive statement?
Well, we're allowed to combine the primitive statements using _logical operators_ to form more complex statements.
This is of course how it works in English too.
These logical operators come from _propositional logic_ and are more or less identical to boolean operators, which if you've done
any computer programming you will very likely be familiar with.

There are #underline[just five] logical operators.
Let's summarize them in a table so that you see how to write them using symbols and get a sense of how they work.
In the following table, I'll use the letters P and Q as placeholders for any mathematical statement,
even complex ones that are themselves formed using the logical operators.

// Create the 4-column table
#table(
    // Set up.
    columns: (auto, auto, auto, auto),
    inset: 8pt,
    align: (left, left, left, left),
    stroke: 0.5pt + luma(200),

    // Header row.
    table.header([Name], [Written], [Pronounced], [How it works]),

    // Data rows.
    [Conjunction], [$P and Q$], [P *and* Q],
    [Both P and Q must be true for the whole statement to be true.],

    [Disjunction], [$P or Q$], [P *or* Q],
    [Either P or Q or both of them have to be true for the whole statement to be true.],

    [Negation], [$not P$], [*not* P],
    [P must be false for the statement to be true.],

    [Conditional], [$P => Q$],[*if* P *then* Q \ or you can say \ P *implies* Q],
    [If P is true then Q must also be true for the whole statement to be true.
     Weirdly, if P is false then all bets are off
     and the statement is true regardless of whether Q is true or false.],

    [Biconditional], [$P <=> Q$], [P *if and only if* Q],
    [Both P and Q have to be the same, either both true or both false, for the whole statement to be true.
     This one is sometimes called *equivalence* and it is sometimes written $P "iff" Q$.],
)

Now spoiler alert! These five operators can be reduced to just one called NAND, and this is often done in computer circuits for efficiency,
but in mathematics we keep all five operators to maximize the descriptive power of our statements.
It would be very challenging to read a complex mathematical statement if it were entirely encoded using only the NAND operator.
Mathematics, although formal and technical, is ultimately a language whose purpose is communication between humans, at least for now.

So we we've been talking a bit about propositional logic.
In fact, mathematics is based on something called _predicate logic_,
which is an extension to propositional logic that includes things called _predicates_ and _quantifiers_. We'll discuss those next.
Predicates are just simple statements about one or more objects, or _nouns_ if you prefer, in the language.
Full predicate logic includes all kinds of predicates, but it turns out that mathematics is based on a restricted form of
predicate logic that includes #underline[only four predicates]. These were alluded to earlier when we talked about the four kinds
of fundamental mathematical statements. They are $=$, $in$, $#true$, and $#false$.
The first two have placeholders on either side which accept the names of objects,
so that you can write two objects are equal, $a=b$,
and you can write that one object is a member of another _set_ object, $a in S$.
It is the predicates that connect the language of logic to the mathematical objects so that you can form mathematical statements.

I like to say predicate logic is where the _logical rubber meets the mathematical road_.

You've probably come across terms like _theorem_, _axiom_, _lemma_, _postulate_, _conjecture_, and _property_ in mathematics textbooks,
and maybe you've wondered what those all mean so let's sort that out now.

First off, they are all just mathematical statements.
The names, however, classify the statements by their status, purpose, and how they came into being.
Let's take a look at each one:

/ Theorem: A statement that has a correct _proof_ associated with it that verifies that it's true.
  A theorem is an important statement in mathematics that people are interested in.
  Try not to confuse the word _theorem_ with _theory_. They are different and I'll explain what a theory is shortly.
/ Lemma: Just like a theorem, a lemma has a correct proof associated with it, but it's not interesting in its own right.
  It's more a means to an end that is used in a supporting role to prove theorems.
/ Axiom: A statement that is true just because you, or someone, says it's true.
  Every mathematical theory, has a few axioms that form the _base layer_ or foundation of the theory.
  The theorems and lemmas are _derived_ or proved from the axioms.
  An example would be the Peano axioms that form the foundation of the theory of the _natural numbers_, aka the whole numbers.
  Now you don't have complete freedom to come up with any old collection of axioms.
  The axioms must be consistent, that is you can't have two axioms that contradict one another.
  Otherwise, your whole theory would be inconsistent.
/ Postulate: Just a fancy name for an axiom. Sometimes the word postulate is chosen over axiom when the statement is somewhat narrow in scope,
  like maybe it applies only to the real numbers for example.
  Michael Spivak has his 13 postulates of the real numbers in his wonderful book "Calculus" @spivak1967calculus.
/ Conjecture: A statement that people are interested in and think might be true, but at the moment no proof of the statement has
  been worked out. There are many famous conjectures out there, Goldbach, Collatz, P versus NP, and so on.
  If you can build a proof for one those, you'll not only change the conjecture into a theorem, but your name will go down in history,
  and you may even win a million dollars!
/ Property: A general term for a statement that says something about one or more mathematical objects,
  and it can be any one of the types of statement that we've just talked about.

I just mentioned the words _theory_ and _proof_ in the previous definitions, so I should explain what those terms mean.

A theory in mathematics, or more properly a _mathematical theory_, is essentially a bunch of mathematical objects
that you or someone else has introduced by declaring them,
combined with a bunch of properties, axioms, theorems, etc., about those objects.
A mathematical theory is not the same as a theory in the physical sciences, like physics say,
where the theory can be overturned at any moment by new, contradictory experimental observations.
No, the theorems in a mathematical theory are watertight and true for all time, provided there are no mistakes in the proofs of course.

A mathematical proof is a tree of mathematical statements glued together by _inference rules_.
This tree is sometimes called a _proof tree_ and sometimes a _mathematical argument_.
Axioms and preexisting theorems are placed at the leaves of the tree and the single theorem being proved is placed at the root.
The inference rules are like little connectors that attach one or more _input_ statements to a single output statement.
If you're building a proof you'll have a whole collection of axioms and theorems to choose from to place at the leaves of your proof tree.
Provided you apply the rules correctly at each stage you'll have a proof of the theorem at the root of your tree.
By the way, all arguments are technically tree structures, and you will come across the exact same concept if you take a rhetoric
class or study law.
If you're looking at a traditional proof in a mathematics textbook,
the proof will be written in that stylized, mathematical language that we discussed previously,
so the tree structure won't necessarily be apparent, but you can rest assured it's there, buried in the technical language of the argument.

I won't be covering proofs in detail here because it would just be too much for this (hopefully) short-ish paper,
but if you're interested in finding out more, the books "How to prove it" by Daniel Velleman @velleman1994prove
and "Using Z" (first 10 chapters) by Jim Woodcock and Jim Davies @usingz are fantastic resources.
To be honest, most people working in technical disciplines like the sciences or engineering never actually build mathematical proofs.
They leave the proof writing to the mathematicians (or AI).
Instead, they pull an existing proof _off the shelf_ and use it, kind of like how you would for a recipe for say oatmeal raisin cookies.
That's what we'll be doing in this paper.


== Quantifiers <ssec:quantifiers>

Ok, let's briefly talk about the most important piece of
mathematical machinery that you've (probably) never heard of, _quantifiers_.

Maybe at some point during your mathematical education you asked how do I know which letters in an an equation
represent variables and which ones represent constants?
For example, in the general quadratic $a x^2 + b x + c = 0$, we're told that $x$ is the variable
whereas $a$, $b$, and $c$ stand for constants.
But _how_ do we know that?

I'll bet you were told that it is _customary_, or a _convention_, to choose letters
from the end of the alphabet for the variables and letters from the beginning of the alphabet for the constants, and that's how you know.
While it's true that there is a convention, that's not quite the whole story.
The full story involves quantifiers.

You may be surprised to learn that just like objects, all mathematical variables, which are sometimes called _indeterminates_ or _unknowns_,
must introduced or _declared_ prior to use. That declaration is done with quantifiers.

The good news is that #underline[there are only two quantifiers], the universal quantifier, represented by the symbol $forall$,
and the existential quantifier, represented by the symbol $exists$.
Quantifiers tell you which letters, or possibly which words or symbols, are being used as the variables in a given mathematical statement,
and very importantly they tell you the _type_ of each variable, that is the type of number or object that the variable can contain.
Also, quantifiers tell you the role of each variable as it relates to the truth of the statement.
The universal quantifier tells you that the statement must be true for #underline[all] values of a variable.
The existential quantifier tells you that the statement must be true for #underline[at least one] value of a variable.
If the quantified statement does not meet these conditions then the statement is false.

We use the universal quantifier to write statements that are true for all values of the variable.
The equations in these statements are known as _identities_.
Here are a couple of quantified identities:

$ forall x:RR {x+x=2x} $
$ forall theta:RR {sin^2 theta + cos^2 theta = 1} $

In the first one, the $forall$ symbol is followed by a declaration of the $x$ variable and we're saying that the statement inside the curly
braces must be true for all values of the $x$ in order for the whole quantified statement to be true.

In the second one, the $forall$ symbol is followed by a declaration of the $theta$ (greek letter theta) variable and again
we're saying that the statement inside the curly braces must be true for all values of the $theta$
in order for the whole quantified statement to be true.

We use the existential quantifier to write statements that are true for one or more values of the variable.
The equations in these statements are known as _conditional equations_.
Here are a couple of quantified conditional equations:

$ exists x:RR {x+5 = 9} $
$ exists x:RR {x^2 + 3 x + 2 = 0} $

Again, we have the declaration of the $x$ variable immediately following the $exists$ symbol.
The first statement is true because when $x$ is equal to 4 the inner equation becomes true.
The second statement is true because when $x$ is equal to -1 or -2 the inner equation becomes true.
Thus, in each case the truth of the statement is _conditional_ on which value is assigned to the variable.

In some sense, the existential quantifier can be viewed as an invitation, or an instruction, to solve for the variable,
that is, to discover which values that when assigned to the variable make the statement in curly braces true.

I should mention that a mathematical statement that is never true regardless of what values we assign to the variable is called
a _contradiction_. The statement is always false. Here's an example:

$ exists x:RR {x+1 = x} $

No matter what value you assign to $x$, the equation inside the curly braces is never going to be true.

If you know a bit of coding, there's a nice analogy to quantifiers that you can implement as loops in your favorite language.
For the universal quantifier, write a loop that checks that a statement is true for every iteration of the loop and if it is,
return true.

Here's an example for the statement $forall n:NN {n+n=2n}$ written in Java:

```java
// Universal quantification.
for (int n = 0; n < 1000, n++)
{
    if (n+n == 2*n)
        continue;
    return false;
}
return true;
```

For the existential quantifier, write a loop that checks that a statement is true for at least one iteration of the loop and if it is,
return true.
Here's an example for the statement $exists n:NN {n+5=9}$ written in Java:

```java
// Existential quantification.
for (int n = 0; n < 1000, n++)
{
    if (n+5 == 9)
        return true;
}
return false;
```

I've used natural numbers here because it's impossible to enumerate all of the real numbers in a computer program.
As a professor once told me, you cannot carry this analogy too far.
The reason is quantifiers are abstract logical operators that we imagine can test infinite values simultaneously,
whereas a computer program can only test finite values sequentially.

Unfortunately, you'll rarely see quantifiers written in mathematical textbooks until you get to higher level topics like _real analysis_.
When you see an equation, usually the quantifier is left implicit.
Personally, I think this does a disservice to the student for a couple of reasons.
First, the quantifier tells you explicitly which symbols are variables and their types.
I mean how do you know $x$ is a real number? The usual answer given is _it's assumed from the context_.
Second, the quantifier tells you what to do with the equation.
Should you use it as an identity or are you supposed to solve it?
To be fair, some texts use the triple equals sign like this $sin^2 theta + cos^2 theta equiv 1$ to indicate that an equation is an identity.
However, I still think that universal quantification should be explained first.
I know this issue caused a lot of confusion for me during my school years.
Well, that's the end of my rant. Sorry!

Ok, with the discussion of mathematical fundamentals out of the way, let's move on to the main topic of this paper.


= Objects relevant to Taylor's theorem <sec:relevant_objects>

It's time to talk about the mathematical objects that are directly related to Taylor's theorem.
Let's begin by laying out all of our _mathematical equipment_ on our workbench, so to speak, and look at each part to understand
what it is and how it works.

I should mention up front that all of the objects we're about to discuss come in _multivariate_ versions,
but here we'll restrict our attention to the single variable (_univariate_) versions because
that's all we'll need to define the superstars of the function world -- sine, cosine, and exponential ($e^x$) -- in terms of Taylor series.
Univariate and multivariate are just fancy names that describe how many arguments a function takes.
Univariate functions accept one argument, whereas multivariate functions accept more than one argument.
Oh and in case you were wondering, yes, multivariate calculus deals with multivariate functions.


== Sequences and series

I'll briefly talk about these objects simply because as a young student, I myself used to get them confused all the time.
I thought a series was a sequence of things, like a TV series. Go figure.

Anyway, it turns out the word _series_ is a technical term in mathematics that means a _sum_ of things.
Let's clear up the terminology now.

A _sequence_ is just a list of mathematical objects such as numbers, functions, n-tuples, or whatever.
In technical language, a sequence is a function from the natural numbers to some type of object.
For example, a sequence of real numbers could be defined as $a:NN->RR$, and a sequence of real functions could be defined as $a:NN->(RR->RR)$.
Most of the time when the term _sequence_ is used alone, it refers to an _infinite sequence_, but you can have finite sequences.
Your grocery list, for example, is a finite sequence of strings.
The standard notation for an infinite sequence is something like ${a_n}$ or sometimes $(a_n)$.
The objects contained in a sequence are called _terms_, and you can refer to them using subscript notation like this:
$a_0, a_1, dots$, and so on.
Also, because every sequence is in fact a function you can use function application notation to refer to the terms like this:
$a(0), a(1), dots$, and so on.

A _series_ is the sum of a sequence of objects and when used on its own, series usually means an infinite sum,
but you may come across the terms _finite series_ or _partial sum_ as well, both of which refer to the sum of a finite sequence.
The word _term_ is used again here to refer to each object being added in series.

There are a couple of notations for series.
The first one uses an ellipsis like this:

$
& 1 + 2 + 3 + dots.c      && #h(1em) #`// Infinite series.` \
& 1 + 2 + 3 + dots.c + 10 && #h(1em) #`// Finite series.` \
$

The second one uses the Greek letter capital sigma like this:

$
& sum_(n=0)^oo n && #h(1em) #`// Infinite series.` \
& sum_(n=0)^10 n && #h(1em) #`// Finite series.` \
$

Here, $n$ is the index variable. It starts at zero and increases by one until the limit, the number on top, is reached.
Usually, the expression after the sigma contains $n$; that is, it's a _function_ of $n$.
By the way, you can choose any name you want for the index variable; $n$, $i$, $j$, and $k$ are popular choices.
If you're wondering how it can be that sigma introduces a variable when we previously said that all mathematical variables
are introduced by quantifiers, you have a point.
It turns out that the sigma notation is syntactic sugar for a complicated expression built with quantifiers,
so quantifiers are still there behind the scenes.

I'll point out that my infinite sum above was chosen to illustrate the two notations as simply as possible,
but it's kind of useless because it just blows up to infinity.

Here's an example of an infinite sum that doesn't blow up and that actually equals a value, 2 in this case:

$
& sum_(n=0)^oo 1/2^n = 2 && #h(1em) #`// Infinite series. Sum of powers of 1/2.` \
$

When an infinite sum equals a value, instead of blowing up, we say it _converges_ or that it is _convergent_.

Now the first notation is simple, but has the disadvantage that it's left to you to figure out the pattern of the terms.
Here's an example of what I mean:

$
1 + 1/9 + 1/25 + 1/49 + dots.c
$

On first looking at this series, you may find yourself scratching your head trying to work out what the pattern is,
but if I re-write it in sigma notation all becomes clear instantly:

$
& sum_(n=0)^oo 1/(2n+1)^2 && #h(1em) #`// Sum of odd square reciprocals.` \
$

Odd numbers can be represented as $2n+1$,
so this series is just the sum of all unit fractions in which the denominator is the square of an odd number

Lastly, I'll quickly mention that if the series happens to be a sum of functions, as opposed to numbers,
then the whole series is itself a function.
Hopefully, that's kind of obvious. There are plenty of examples of series of functions coming up.

== Polynomial functions <ssec:polynomial_functions>

A polynomial function is a function whose body is a #underline[finite] sum of terms where each term is the product of a coefficient and
a variable raised to a natural number (positive integer) power.
Here's an example:

$ f(x) = x^2 + 3 x + 2 $

We should give the formal definition of the function by declaring it first and then state how it behaves using
the universal quantifier discussed earlier, so let's do that now.

$
& f:RR -> RR; \
& forall x:RR {f(x) = x^2 + 3 x + 2}; \
$

In this example, the function is _real_, meaning that it takes a real number as its input and returns a real number
as its output, and as you can see the function is defined that way.
However, if someone hands you some random polynomial function, it is usually assumed to be _complex_,
because that's the most general type of polynomial function. Here is how that looks in our formal language:

$
& f:CC -> CC; \
& forall x:CC {f(x) = x^2 + 3 x + 2}; \
$

We call this kind of definition an _axiomatic definition_ because
the universally quantified statement about the function is not something we _derive_ logically or prove somehow.
Instead, it's something we're just saying, or _declaring unilaterally_ if you like,
and in this case it says exactly how we _want_ our function to behave for each value in its domain.
In other words the statement is an _axiom_.

We can classify any polynomial function in several ways:

- by the type of the coefficients
- by the number of terms
- by the highest power of any of the terms
- by the number of variables

A polynomial function with integer coefficients is called an _integer polynomial function_.
One with real coefficients is called a _real polynomial function_,
and one with complex coefficients is called a _complex polynomial function_.

Polynomial functions with one, two, or three terms are called _monomial_, _binomial_, or _trinomial_ respectively.
Sometimes a polynomial function with two or more terms is called a _multinomial_ polynomial function.

The highest power of the variable in any term is called the _degree_ of the polynomial function.
Polynomial functions with degree 1, 2, and 3 are called linear, quadratic, and cubic, respectively,
and one with degree zero is just a constant.

You can also have polynomial functions with more than one variable, but as mentioned earlier we're only going to be talking
about single variable, _univariate_, functions here.

If we want to write a general polynomial function concisely, we can use sigma notation like this:

$ sum_(k=0)^n a_k x^k $

Here, $k$ is an index that runs from zero up to and including the degree $n$.

The coefficient on each term is represented by $a_k$, which is the $k$#super[th] coefficient,
and $a_k$ is nothing more than a function from the natural numbers into the real or complex numbers
like this:

$ a:NN -> CC; $

It's also common to represent a general polynomial function with a function parameterized by the degree $n$ like this:

$ P_n (x) = sum_(k=0)^n a_k x^k $

I'll note here that parameters expressed as subscripts like this are really just arguments to the function in disguise.
The purpose of the subscript notation is to draw your attention to the fact that the particular argument, $n$ in this case,
is meant to be held fixed while the other argument $x$ varies independently. Essentially, for each $n$ we get a function of $x$.
The process of generating a single argument function of $x$ this way by supplying one of the two arguments is called _currying_.
Currying is a little beyond the scope of this paper,
but if you remember that subscripted _parameters_ are really just arguments you'll be fine.


== Taylor polynomials <ssec:taylor_polynomials>

The whole point of the Taylor polynomial is to approximate some function $f$ at some point $c$,
called the center, using a polynomial function. The reason for doing this is because polynomial functions are easy to compute.
And, the more terms we add to the Taylor polynomial the better the approximation becomes.
In fact, Taylor's theorem quantifies precisely how much better the approximation gets as you add more terms.

Let's start by describing what the Taylor polynomial actually is and how it's built,
and then we'll go over the reason why it's built the way it is.

The Taylor polynomial is just a polynomial function with special coefficients.
Here's what those special coefficients look like:

$ (f^((k))(c))/k! $

The coefficient is the $k$#super[th] derivative of the function $f$ -- the one we're trying to approximate --
applied to some constant $c$, called the _center_,
all divided by the factorial of $k$, where $k$ is an index that runs from zero up to and including the degree of the polynomial function.
Here's what each term of a Taylor polynomial looks like:

$ (f^((k))(c))/k! (x-c)^k $

Let's say we want a Taylor polynomial of degree 3.
Here's what that would look like:

$ (f^((0))(c))/0! (x-c)^0  + (f^((1))(c))/1! (x-c)^1 + (f^((2))(c))/2! (x-c)^2 + (f^((3))(c))/3! (x-c)^3 $

See how $k$ runs from zero up to and including 3.
But wait a second! Is that really a polynomial function? I mean each term has a coefficient but it's multiplying $(x-c)$ not $x$. Hmm...
Well, yes it is a polynomial function, but to see why we'll need to expand some of the terms.

The first term ($k=0$) is just $f(c)$, because $ f^((0)) = f$, $0! = 1$, and $(x-c)^0=1$. So the first term is just a constant.

If you distribute the coefficient over $(x-c)^1$, the next term ($k=1$) looks like this:

$ (f^((1))(c))/1! x - (f^((1))(c))/1! c $

This is a polynomial function of degree 1.

If you expand $(x-c)^2$ and distribute the coefficient, the third term ($k=2$) looks like this:

$ (f^((2))(c))/2! x^2 - (f^((2))(c))/2! 2x c + (f^((2))(c))/2! c^2 $

It's still a polynomial function, this time of degree 2.

So each one of these expansions is by itself a polynomial function, and if we add them all together we still have a polynomial function.
In other words, the Taylor polynomial is indeed a polynomial function.

Now you may have one other nagging doubt regarding the Taylor polynomial.
If the goal is to use the Taylor polynomial and its unbounded version the Taylor series, to _define_ the function $f$,
how do we know the derivatives of $f$ before we have the definition?
That's a good question, and one we'll address later when we develop the Taylor series for the sine function from scratch,
so hold that thought for now.

Going forward we don't want to have to write out every Taylor polynomial in long form,
so of course we'll make use of sigma notation to express things more concisely.
For the Taylor polynomial of degree 3 that we showed earlier, the sigma notation version looks like this:

$ sum_(k=0)^3 (f^((k))(c))/k! (x-c)^k $

In general, for some $n$-degree Taylor polynomial the sigma notation version looks like this:

$ sum_(k=0)^n (f^((k))(c))/k! (x-c)^k $

We can make things even more concise by using a notation parameterized by the degree $n$ and the center $c$:

$ T_(n,c)(x) = sum_(k=0)^n (f^((k))(c))/k! (x-c)^k $ <eq:taylor_polynomial>

Of course, the Taylor polynomial is just a special case of the polynomial function that we discussed previously,
so I should give the excruciatingly formal definition of it, and since in this paper we'll only be discussing real Taylor polynomials
I'll _keep it real_.
Here's the formal definition of the function:

$
& T_(n,c):RR -> RR; \
& forall x:RR {T_(n,c)(x) = sum_(k=0)^n (f^((k))(c))/k! (x-c)^k}; \
$

There's one last thing to mention before we move on.
Some authors like to call the center point the _anchor point_ and denote it with the letter $a$.

Now let's talk about why the Taylor polynomial is constructed this way.

A long time ago, back in the early 1700's, a very smart person -- a genius in fact -- Brooke Taylor,
reasoned that if you're trying to approximate an arbitrary function $f$ with a polynomial function at and near some point $c$, the center,
you should probably construct your polynomial function so that it matches the first few derivatives of $f$ at the point $c$.
That way, not only will $f$ and your polynomial function match exactly at point $c$, but in some neighborhood _around_ $c$
the slopes of the functions will match, their curvatures will match, and so on.
The more terms you add to your approximating polynomial function, the more of its properties will match those of $f$
and therefore the more closely it will approximate $f$.
The Taylor polynomial $T_(n,c)$ is purposely designed so that it matches the value of $f$ at $c$
and similarly all of its derivatives match those of $f$ at $c$
up to and including the $n$#super[th] derivative.

Let's look at an example to see how this works.
Suppose we want to approximate the function $f(x) = x^4$ at 2 (our chosen center) with a Taylor polynomial.
IRL we probably wouldn't ever do this because $x^4$ is simple enough to calculate,
and of course $x^4$ is already a polynomial function,
but this example is just for demonstration purposes.

Ok, let's start by listing the first four derivatives of $x^4$ along with the values of those derivatives evaluated at our center 2.
By the way, I'm counting the zeroth derivative, i.e. $f^((0))$, as the first one. This is just the function itself.
Here's what we get:

$
& f^((0))(x) = x^4      #h(8em)     & f^((0))(2) = 16 \
& f^((1))(x) = 4x^3     #h(8em)     & f^((1))(2) = 32 \
& f^((2))(x) = 12x^2    #h(8em)     & f^((2))(2) = 48 \
& f^((3))(x) = 24x      #h(8em)     & f^((3))(2) = 48 \
$

Now here is Taylor polynomial of degree 3 centered at 2, i.e. $T_(3,2)(x)$, for $x^4$:

$ ((x^4)^((0))(2))/0! (x-2)^0  + ((x^4)^((1))(2))/1! (x-2)^1 + ((x^4)^((2))(2))/2! (x-2)^2 + ((x^4)^((3))(2))/3! (x-2)^3 wide $

We have already listed the first four derivatives of $x^4$ evaluated at 2 so let's substitute those values in now:

$ 16/0! (x-2)^0  + 32/1! (x-2)^1 + 48/2! (x-2)^2 + 48/3! (x-2)^3 $

Finally, doing some arithmetic (recall $0! = 1$, $1! = 1$, and $(x-2)^0 = 1$) we get:

$ T_(3,2)(x) = 16 + 32 (x-2)^1 + 24 (x-2)^2 + 8 (x-2)^3 $

Now let's compute the first four derivatives of our Taylor polynomial, and again I'm counting the zeroth derivative as the first one.
We're going to use the chain rule here, so you may be thinking that things are about to get complicated.
However, it turns out that because the inner function in each term is $(x-2)$, its derivative is just 1,
so that we can, for all intents and purposes, ignore the chain rule and just differentiate the outer function of each term.

$
& T_(3,2)(x)^((0)) = 16 + 32 (x-2)^1 + 24 (x-2)^2 + 8 (x-2)^3 \
& T_(3,2)(x)^((1)) = 32 + 48 (x-2)^1 + 24 (x-2)^2 \
& T_(3,2)(x)^((2)) = 48 + 48 (x-2)^1 \
& T_(3,2)(x)^((3)) = 48 \
$

Remember that Brooke Taylor's original idea was that the derivatives of the Taylor polynomial should match the derivatives of the function
we're approximating exactly at $c$, so the four derivatives of our $T_(3,2)(x)$ better match the derivatives of $x^4$ exactly at 2;
otherwise we'll have old Brooke to answer to.
Let's check that now:

$
& T_(3,2)(2)^((0)) = 16 \
& T_(3,2)(2)^((1)) = 32 \
& T_(3,2)(2)^((2)) = 48 \
& T_(3,2)(2)^((3)) = 48 \
$

They match perfectly. Good!

According to Brooke Taylor, the fact that the first four derivatives of our Taylor polynomial match the first four derivatives of $x^4$
should make $T_(3,2)(x)$ a pretty good approximation of $x^4$ in the neighborhood of 2.
At this point, you'd be justified in asking what do I mean by _neighborhood_, and it's fair to say I have been a bit hand-wavy
on this terminology so far.
The precise meaning of neighborhood and how good of an approximation the Taylor polynomial is to the function is precisely the topic
of Taylor's theorem, so let's put a pin in that question for now.

To get a visual of how the approximation works, it's helpful to examine the system in a graphing calculator.
We'll assume Desmos here, but there are other graphing solutions like Geogebra or Wolfram Alpha.

Start by copy-pasting the target function $f(x) = x^4$ and the
Taylor Polynomial \
$T_(3,2)(x) = 16 + 32 (x-2)^1 + 24 (x-2)^2 + 8 (x-2)^3$
into Desmos cells.
Unfortunately, Desmos doesn't allow more than one subscript on function names, so you'll need
to name the Taylor polynomial function something like $T(x)$.
You'll notice immediately that the approximation is really good at and around $c=2$ for degree $n=3$.
But what about for other values of $c$ and $n$?
You study what happens at other values by setting up a _general_ Taylor polynomial in Desmos.
Be warned, the set up is a bit clunky.
Here's how.

First, you'll need a couple of sliders for $n$ and $c$.

Next you'll need to enter a list of derivatives of $f$ evaluated at $c$:

$ D = [f(c), f'(c), f''(c), f'''(c), f''''(c), f'''''(c), f''''''(c), f'''''''(c)] $

Desmos doesn't support the superscript notation for derivatives, so you have no choice but to use all those primes.

Finally, enter the general Taylor polynomial itself:

$ T(x) = sum_(k=0)^n D[k+1]/k! (x-c)^k $

Note: Desmos uses 1-based indexing for lists. That's why we have $D[k+1]$ instead of $D[k]$ in the coefficient.

Playing around with the sliders you'll discover a couple interesting things.

First, for $n=3$ the approximation is really good for $c!=0$, but at $c=0$, $T(x)$ is just zero everywhere.
Not good, but you can see why: $x^4$ and all of its derivatives are equal to zero when evaluated at zero.
That makes the whole approximation equal to zero for $c=0$.
This is not always the case however. For many functions, the approximation is very good at $c=0$.
In fact, a Taylor polynomial centered at zero has a special name; it's called a Maclaurin polynomial.
You can easily change the target function in your Desmos set up to another one, sine for example, by setting $f(x) = sin(x)$.
Try it and see what happens.

Second, you'll notice that if you increase the degree to 4 or more, the approximation is perfect.
In other words, the Taylor polynomial becomes exactly equal to the target function $x^4$.
Perhaps it's not too surprising that the Taylor polynomial morphs itself into the target polynomial when its degree
matches the degree of the target polynomial function.
This phenomenon underscores why there is little value to approximating polynomial functions with Taylor polynomials.
The real pay off comes with approximating other kinds of functions, such as the transcendental functions
$sin x$, $cos x$, and $e^x$.

Ok, so that about wraps it up for Taylor polynomials.
A Taylor polynomial is nothing more than an ordinary polynomial function with special coefficients engineered
so that when evaluated at the center $c$,
the value and the values of the first $n$ derivatives match those of the function being approximated.
We left a couple of questions regarding neighborhoods and how to get the derivatives of $f$ unresolved,
but we'll address those in due course.


== Power series <ssec:power_series>

Right of the bat, I'll point out that power series are functions.
I make this point here to underscore that power series are different from the usual infinite series,
which are sums of _constant terms_ where the sum itself is just a number, not a function.
You can think of a power series as kind of _infinite version_ of a polynomial function,
with an infinite number of terms and an infinite degree.
Now strictly speaking, a power series is not a polynomial function, because, obviously,
one of the defining characteristics of polynomial functions is that they have a finite number of terms and consequently have a finite degree.
That said, the analogy is good enough to help us understand this new object.
Here is the definition of a general power series using sigma notation:

$ sum_(n=0)^oo a_n (x-c)^n $ <exp:power_series>

Just like in the sigma notation for polynomial functions, there is an index, but this time the index runs from zero all the way to infinity.
For this reason, we usually name the index $n$ as opposed to $k$.
And just like with polynomial functions, there is a coefficient $a_n$, which again is a function from the natural numbers to the real
or complex numbers.
Notice, however, that there is a new feature, the center $c$.
Because power series have an infinite number of terms, we need to worry about _convergence_, so let's talk about that now.

Technically, the sigma notation we used in @exp:power_series[expression] is not quite right.
In fact, what we wrote is a kind of notational convenience, sometimes called _abuse of notation_ in mathematics textbooks,
that's more or less suggestive of the meaning we intend.
The problem is the infinity symbol $oo$ on top of the $sum$ symbol, which represents a _completed infinity_, but what we actually
want is the value that the sum approaches as $n$ increases without bound.
In other words, we need a limit, like this:

$ lim_(n->oo) sum_(k=0)^n a_k (x-c)^k $ <exp:power_series_limit>

If you're familiar with calculus,
you may recognize the similarity of the notational convenience for power series to that of the _improper integral_,
which, as it turns out, is the limit of a definite integral.
All of that said, the convenient but slightly incorrect sigma notation we used in @exp:power_series[expression]
is customary in mathematics, so we'll continue to use it here.

We said that a power series is just a function, and as a result, we can give it a name, say $f$.
The value of our power series function $f$ evaluated at some value $x$
is the value the underlying sum approaches as $n$ increases without bound.
In other words, the value is the limit shown in @exp:power_series_limit[expression]
But, as is the case with any limit, we have to be concerned about whether that limit exists or not.
It turns out that this limit for any power series is guaranteed to exist at the center, $x=c$, but it may or may not exist elsewhere.
The region around $c$ where the limit _does_ exist is known as the _interval of convergence_, or the IOC.
For values inside the IOC, the power series _converges_ and the function has a value; it is _defined_.
On the other hand, for values outside the IOC, the power series _diverges_, which means the value of the function at those
outside points shoots off to positive or negative infinity, and the function is _undefined_.
It will probably come as no surprise to you that the IOC is in fact the _domain_ of the function.
I'm sure you'll agree that the domain is a pretty important characteristic of any function,
so it's a good thing we're exploring it thoroughly here.

The distance from the center to the outer edges of the IOC is called the _radius of convergence_, or the ROC.
Why _radius_? Recall we mentioned that the default type for domain and range of polynomial functions is the complex numbers.
This is true for power series too.
That is, in its most general form, the power series is a complex valued function of the complex numbers.
The complex numbers can be visualized as existing in a plane.
The region around $c$ where the power series converges is therefore a disc in the complex plane, not just straight line interval in the reals.
Some authors call this region in the complex plane the _disc of convergence_, or the DOC, to distinguish it from a real interval.
To keep things simple, we're going to discuss only real power series, so we will only need to think about IOCs, not DOCs.

Let's put everything we've learned about power series into one formal definition.
We can use any function name we like for the power series. Here we'll just use $f$ again.
Here's the definition for a general real power series:

$
& a:NN -> RR; #h(4em) #`// General coefficient function.` #h(12em) \
& f:RR -> RR; #h(4em) #`// The power series function.` \
& \
& #`// For every real number x, if x is within the IOC (denoted "I" here) ` \
& #`// then f(x) is the limit of the sum as n increases without bound.` \
& forall x:RR {x in I => f(x) = sum_(n=0)^oo a_n (x-c)^n}; \
$

Notice that I've been suspiciously vague about that IOC. I just named it $I$, but gave no further details about it. Let's see why.
If you know something about real intervals you'll know that they come in a four varieties
depending on whether the endpoints are included in the set or not.
An interval by the way, is just a set of contiguous points on the real number line.
Suppose you have an interval with endpoints, say $a$ and $b$.
Your interval can be an _open interval_ $(a,b)$,
where neither endpoint is included,
it can be a _closed interval_ $[a,b]$, where both endpoints are included,
or it could be one of two _half-open_ intervals $[a,b)$ and $(a,b]$, where either $a$ or $b$ is included but not both.
Here's the set builder notation for each of those four kinds of interval:

$
(a,b) &= { x in RR | a < x < b }   && #h(1em) #`// Open` \
[a,b] &= { x in RR | a <= x <= b } && #h(1em) #`// Closed` \
[a,b) &= { x in RR | a <= x < b }  && #h(1em) #`// Half-open` \
(a,b] &= { x in RR | a < x <= b }  && #h(1em) #`// Half-open` \
$

The IOC for a power series can be any one of these four cases.
If you're given some arbitrary power series, the main thing you need to do next is to work out its IOC.
To do this you will normally use a _series convergence test_.
There are several of these tests. A couple of common ones are the _ratio test_ and the _root test_.
Now, the convergence test will give you the radius of convergence, but it won't tell you whether the endpoints are included in the IOC or not.
To see what I'm talking about here, it's best to look at a straightforward example.
Assume you've been given the following power series and you need to work out its IOC.

$ f(x) = sum_(n=0)^oo (x-3)^n / (n+1) $

For this power series, the center is 3 and the coefficient is $1/(n+1)$.

We'll use the ratio test for this one, for no better reason than it's kind of the default.
If a particular test doesn't work for some reason, use your best judgement to choose another one.
For the ratio test, we first calculate a limit L using the following formula.

$ L = lim_(k->oo) |a_(k+1)/a_k| $

In this formula, the $a_k$ refers to each _whole_ term of the series, not just the coefficient, so just be aware of that gotcha.
The ratio test establishes a limiting value of the ratio of two consecutive terms in the series
represented by $a_k$ and $a_(k+1)$ in the formula.
For an ordinary series these two terms will always be just numbers, and the limit $L$ will be a number.
However, for a power series, not only is the whole series a function of $x$, but also each individual term is a function of $x$,
so the calculated limit will be a function of $x$. In other words, the limit will be $L(x)$.
Essentially, for a power series, the ratio test formula looks like this:

$ L(x) = lim_(k->oo) |(a_(k+1) (x)) / (a_k (x))| $

The limit tells us the behavior of the power series for each value of $x$. Here's how it works:

- If $L(x) < 1$ then the series converges at $x$.
- If $L(x) > 1$ then the series diverges at $x$.
- If $L(x) = 1$ then the test is inconclusive at $x$.

So the region where the power series converges is all the values of $x$ where $L(x)<1$,
and at all the values of $x$ where $L(x)>1$ we know for sure that the series diverges (shoots off to infinity).
But, at the endpoints, let's call them $a$ and $b$ again, $L(a)=1$ and $L(b)=1$, the test is inconclusive,
so we'll have to test those points separately.

Ok, so applying the ratio test to our example power series we get this:

$
L(x) &= lim_(k->oo) |(a_(k+1) (x)) / (a_k (x))| \
     &= lim_(k->oo) |(x-3)^(k+1) / (k+2) div (x-3)^k / (k+1)| \
     &= lim_(k->oo) |(x-3)^(k+1) / (k+2) times (k+1)/(x-3)^k| \
     &= lim_(k->oo) |(x-3) (k+1)/(k+2)| \
     &= lim_(k->oo) |(x-3) (1+1/k)/(1+2/k)|  = |x-3| \
$

All right, we have found that $L(x) = |x-3|$, and we know that when it's less than 1 our power series definitely converges,
so we can at least work out the contiguous part of our IOC like this:

$
|x-3| < 1 \
-1 < x-3 < 1 \
-1+3 < x < 1+3 \
2 < x < 4 \
$

Now we can see that the endpoints of the interval are 2 and 4.
At these two values of x, our limit $|x-3|$ is equal to 1, and we know that the ratio test is inconclusive when $L(x) = 1$.
Since the ratio test has nothing to say about the endpoints, we need to test each one separately.
We do this by plugging in each endpoint into our original power series and seeing what happens.

$
f(4) &= sum_(n=0)^oo (4-3)^n / (n+1) \
     &= sum_(n=0)^oo 1 / (n+1) \
$

Oh, now that's interesting.
The series that we got by plugging in the endpoint 4 is none other than the world famous _harmonic series_.
This series is known to diverge. You can check out the proof by Nicole Oresme which he developed around 1350.
The proof is both elegant and easy to understand.

Let's try the other one.

$
f(2) &= sum_(n=0)^oo (2-3)^n / (n+1) \
     &= sum_(n=0)^oo (-1)^n / (n+1) \
$

Wow! The series that we got by plugging in the endpoint 2 is none other than the world famous _alternating harmonic series_.
This series is known to converge. Check out the _alternating series test_ for more information on how we know it converges.
So now we know the behavior of our power series at both endpoints. We know it converges at 2 and diverges at 4.
With these results we can write down our IOC like this:

$ 2 <= x < 4 $

We have ourselves a _half-open_ interval. Using proper interval notation it is $[2,4)$.

The _radius of convergence_ (ROC) is the distance from the center, 3, to either one of the endpoints, so the ROC is 1.
It's worth noting here that for some power series, the IOC is the entire real number line and the ROC is $oo$.
For example, the IOC for the sine function is $(oo,oo)$, i.e. the entire set of real numbers.
Ok, so that concludes our example and concludes our discussion of power series. Let's keep going.


== Taylor series <ssec:taylor_series>

Fortunately, the Taylor series is easy to understand because it's just a power series with the same special coefficients
that we already saw when discussing Taylor polynomials earlier.

Here is the definition of the Taylor series:

$ sum_(n=0)^oo (f^((n))(c))/n! (x-c)^n $ <exp:taylor_series>

The Taylor series is a function, of course, with the usual center $c$, and again it's one of those limits of a sum that we
talked about in the power series section.

Now, you may be surprised to learn that the Taylor series doesn't play a huge role in our explanation of Taylor's theorem.
It turns out that it's more important in a kind of second act,
where we see what happens to the Taylor polynomial as we let $k$ increase without bound.
Spoiler alert! Under those conditions the Taylor polynomial _becomes_ the Taylor series, and the Taylor series ends up _becoming_
the function we were approximating in the first place.
Well, this happens for certain functions, and those functions are called _analytic functions_.
The fact that the limit of Taylor polynomial becomes the exact function is a theorem, but there isn't a universally accepted name for that theorem.
The most commonly used name I could find is "Convergence of Taylor Series Theorem", which is used in various papers from reputable universities.
Another fairly common name is "Taylor series representation theorem".
We'll talk about this theorem a bit more later.

At last we are finally in a position to launch into the details of Taylor's theorem.


= Taylor's theorem <sec:theorem>

In this section, we're going to develop Taylor's theorem step-by-step using common sense reasoning.
We'll start with the basics and then gradually add in the technical details.
At the end we'll do a simplification that will give us a more practical version of the theorem that we can use to build approximations.


== The basics <ssec:basics>

If you try to approximate one function, say $f$ with another function, say $g$, in most cases you're going to have a little something left over,
a difference, which you can represent with yet another function, say $d$.
This is the nature of approximation. You don't always get an exact match.
You may get something close, but there's usually going to be a difference.
In other words, for each value of $x$, the actual value of the approximated function at $x$, $f(x)$ is going to be
$g(x)$ plus some difference $d(x)$.
We can state this idea in mathematical language like this:

$
forall x:RR{f(x) = g(x) + d(x)}
$

But why would we want to approximate $f$ in the first place?
Well, maybe we don't know how to calculate $f$. How can that happen?
It could be that we know some geometric facts about the function $f$ and some basic properties,
but maybe we don't have a full _algebraic_ expression for it.
Without an algebraic expression for the function, we can't make an algorithm to compute its output value for any input value.
This situation comes up more than you might think.
There are functions called _transcendental functions_ that do not have _algebraic_ representations --
they _transcend_ algebra.
Some examples include the aforementioned _super stars_ of the function world, sine, cosine, log, and the exponential function $e^x$.
Those are some pretty important functions, so we better have a way to calculate them, at least to an arbitrary level of precision.
That's where Taylor's theorem comes into play.
It gives us an algebraic approximation for these transcendental functions, so that we can approximate their values pretty closely;
in fact as close as we like.
And what is the algebraic approximation that we use? Well, of course it's the Taylor polynomial.
Taylor's theorem says that we can approximate a function $f$ with a Taylor polynomial and we will have a difference,
which in the context of Taylor's theorem is called the _remainder_, or sometimes, the _error_.
Let's rework our previous statement, but this time we'll replace $g$ the Taylor polynomial and $d$ with the remainder function.
Because both the Taylor polynomial and the remainder function have a degree $n$, we'll need to include a quantifier for all of those degrees.
Also, there's a center $c$ that for now we'll just assume is some constant defined somewhere.
In fact, the center is quite often zero.
With those changes, our reworked statement looks like this:

$
forall n:NN{forall x:RR{f(x) = T_(n,c)(x) + R_(n,c)(x)}}
$

You can see that this statement is true for every natural number $n$, where $n$ is the degree of the Taylor polynomial.
The general idea here is as you increase $n$ the Taylor polynomial gets more accurate
and the remainder gets smaller, so you can think of $n$ as a knob that you can turn, maybe like a volume control.

This statement is pretty good, but if you look closely you can probably see a problem.
Right now the statement says that we're approximating over the _entire_ real line.
For a number of reasons, we'll want to be a more specific than that and say precisely where on the real line we're
performing this approximation of $f$.
One reason is that the accuracy of the approximation will often get worse the further away from the center we get,
so we'll probably want to work within small region around the center.
Another reason is perhaps we're working with a function that isn't even defined for all real numbers.
For example, the natural log function $ln$ is only defined for the positive reals.
For these reasons, we need to restrict our approximation to a particular _region of interest_ around the center $c$.

Taylor's theorem accommodates this region of interest by requiring that $x$ and $c$ lie within an open interval,
which we'll call $I$.
Now the function $f$ that we're approximating had better be defined for all points within that interval.
Otherwise, what would be the point of approximating it?
The interval doesn't necessarily have to be the whole domain of $f$, but it does at least have to be a subset of the domain. 
For many functions, like sine for example, the domain is the whole real line and in those cases
it sometimes makes sense just to use the whole domain as the interval, so we set $I = (-oo,oo)$, or equivalently $I = RR$.
In contrast, the domain of the natural log function $ln$ is the positive reals, so in this case we may want to set $I = (0,oo)$.
Here's the updated version of our evolving statement that includes the interval requirement:

$
forall n:NN{forall x:RR{c in I and x in I and x != c => f(x) = T_(n,c)(x) + R_(n,c)(x)}}
$

We're assuming that $I$ contains the center $c$. We have also stipulated that $x!=c$.
This is because when evaluated at $c$, the Taylor polynomial equals $f(c)$, by definition.
Taylor's theorem is concerned with what happens _around_ the center but not what happens exactly at the center.

Recall we said that the Taylor polynomial is just a polynomial function,
which we know from experience should be easy to compute provided we have the coefficients. More on those coefficients later.
So our latest statement says we can approximate a function $f$ by computing the value of the Taylor polynomial of some degree $n$
at $x$ and we will have a remainder. The remainder measures how inaccurate our approximation is.
The bigger the remainder the worse of an approximation we have.
Now unfortunately we can't calculate an exact value for the remainder,
but we can figure out a range of values and calculate the maximum error within that range.
The maximum is a kind of worst case remainder.

I mean think about it for a second. If we could compute the exact value of the remainder then we wouldn't have an approximation anymore;
we'd have the actual function itself.

In order to see how this all works, we need to delve into the remainder in more detail, so let's do that now.
The remainder function is defined like this:

$
R_(n,c)(x, z) = (f^((n+1))(z))/(n+1)!(x-c)^(n+1)
$
<eq:remainder_function>

Be aware that there are a few different versions of the remainder function.
This one is called _the Lagrange form of the remainder_ and is the one commonly found in popular calculus textbooks.

Notice how the remainder picks up at $n+1$, right where the Taylor polynomial left off.
In fact, it's pretty much the $(n+1)$#super[th] term of the Taylor polynomial, but with one small twist;
there's a new variable $z$ in the expression.
We can think of the remainder as the next term of the Taylor polynomial, but with a teaspoon of uncertainty thrown in.
That $z$ variable represents the uncertainty in the remainder.
Now $z$ is a new mathematical variable in this expression, so we had better introduce it with a quantifier, but which one?
We'll we know $z$ exists, but we don't know its value.
For situations like this we use the existential quantifier.\
Let's do another re-work:

$
forall n:NN{forall x:RR{c in I and x in I and x != c => exists z:RR{f(x) = T_(n,c)(x) + R_(n,c)(x,z)}}} #h(2em)
$

Now in Taylor's theorem, the value of $z$ lives somewhere _in between_ the center $c$ and the value of $x$.
The tricky part is we don't know if the value of $x$ is bigger or smaller than $c$, so in order to say that $z$ lies between
the two, we have to account for both situations.
In other words, we have to say where $z$ is when $x>c$ *and* when $x<c$.
We need to say something like if $x>c$ then $c<z<x$ and if $x<c$ then $x<z<c$.
To write an _if-then_ statement in mathematics we use the _implies_ logical operator which is represented by the symbol $=>$.
We're also going to need the _and_ logical operator, represented by the symbol $and$, to say that two things are true at the same time.
Let's put all of this together and write the the restriction on $z$ in symbols like this:

$
(x > c => c < z < x) and (x < a => x < z < c)
$

Technical note: the parentheses around the if-then statements are necessary because the $=>$ operator
has _lower precedence_ in logic than the $and$ operator.
Without the parens the $and$ operator would bind the middle two statements together
like this $c < z < x and x < a$ which is definitely not what we meant to say.

You know what though; that's a real mess.
I mean who cares whether $x$ happens to be greater than or less than $c$? We just want $z$ to be _in between_ $c$ and $x$.
Why don't we clean it up a bit before moving on.
Let's unilaterally declare some new, convenient notation for intervals where we don't know, or don't care what order the end-points are in.
We'll say $(c|x)$ is the _open_ interval between $c$ and $x$ without regard to the order of $c$ and $x$.
We'll also say $[c|x]$ is the _closed_ interval between $c$ and $x$ without regard to the order of $c$ and $x$.
So the vertical bar inside parens and square brackets denotes the _unordered_ versions of the open and closed intervals.
Now we can rewrite the previous statement about $z$ like this:

$
z in (c|x)
$

OK, it's time for yet another rework.
We're going to stuff the statement about the value of $z$ into our prototypical statement for Taylor's theorem.
This statement is going to get pretty busy so I'll reformat it over multiple lines.
That way, it won't be so dense and you'll be able to see more easily how the quantifiers are
nested inside of one another, kind of like those Russian matryoshka dolls.
If you've done some coding, this new layout should look pretty familiar. It looks a little bit like nested loops. \
Here's the new statement:

#mono-math(<thm:basic>)[
$
& forall n:NN \
& { \
& #h(2em) forall x:RR \
& #h(2em) { \
& #h(4em) c in I and x in I and x != c => \
& #h(4em) exists z:RR \
& #h(4em) { \
& #h(6em) z in (c|x) and f(x) = T_(n,c)(x) + R_(n,c)(x,z)  \
& #h(4em) } \
& #h(2em) } \
& } \
$
]

In words, this rather complicated mathematical statement says this:
assuming we have a Taylor polynomial built to approximate a function $f$, and centered at some point $c$,
and we have the corresponding remainder function,
then for each natural number $n$ and for each real number $x$, if $x$ is within $I$ and not equal to $c$,
there is some value $z$ that sits strictly in between $x$ and the center $c$ such that $f(x)$ is equal to the 
Taylor polynomial evaluated at $x$ plus the remainder evaluated at $x$ and $z$.

This statement turns out to be super useful because although we don't know the precise value of $z$,
we do know that it is always somewhere between our current value for $x$ and the center $c$, so we can calculate the _maximum_
value of the remainder function for each $x$.
As we crank up the degree of the approximating Taylor polynomial, we can check the maximum value of the remainder to see
if the approximation is accurate enough to meet our requirements.

Ok, we're real close now to having the complete formal statement of Taylor's theorem.
We just have a couple of picayune details that we need to include.
Almost all theorems have _preconditions_, constraints on objects that specify exactly under what circumstances
the main statement in the theorem applies.
Taylor's theorem is no exception, so we'll need to specify those preconditions.
However, in order to formulate the preconditions, we'll first need to understand some important properties of functions
that come from the world of calculus. Let's take a look at those next.


== Properties of functions <ssec:properties_of_functions>

In order to define the preconditions of Taylor's theorem we must first understand four properties of functions that come from calculus.
Recall that a property is nothing more than a mathematical statement about one or more mathematical objects.
In this section, we're going to talk about two concepts, _continuity_ and _differentiability_,
but for each concept there is a basic _point_ version plus an _interval_ version, making four properties in total.
At the end of the section we'll look at a way to make these properties more concise and readable using _macros_.


=== Continuity at a point <sssec:continuity_at_a_point>

A function is continuous at a point, let's call it $a$, if the limit of the function as $x$ approaches $a$ is in fact $f(a)$.
We can write this fact like this:

$
lim_(x->a) f(x) = f(a)
$
<prop:continuity_at_a_point>

What this means is the value that the function appears to be approaching as $x$ gets super close to $a$ is in fact the
value the function actually achieves when $x$ finally gets right on top of $a$.
You would probably kind of expect this to always be the case, but in reality it's not always true.
To see why let's have a look at a function that is not continuous, that is it's _discontinuous_ at a point.
Say we define the following function piecewise:

$
f(x) = cases(x^2 "if" x !=2,
             8 "if" x = 2)
$

At everywhere except $x=2$ this function behaves exactly like $x^2$.
As $x$ gets closer and closer to 2, $f(x)$ gets closer and closer to 4, so the limit of the function at 2 is 4,
i.e., $lim_(x->2) f(x) = 4$.
However, limits have nothing to say about the situation when $x$ actually reaches the target value, 2 in this example;
they only tell you what happens as $x$ get super close to the target,
and in this case our function suddenly jumps to 8 when $x$ reaches 2.
That sudden jump by the way is called a _discontinuity_.
So now look back at our definition of continuity at a point in @prop:continuity_at_a_point[statement].
Is this statement true for our function at the target value 2?
In other words is the statement $lim_(x->2) f(x) = f(2)$ true? Nope!
Why? Because the limit on the left is 4, as we saw earlier, but $f(2)$ on the right is 8, and 4 is not equal to 8.
Ok, that was a fairly long winded explanation of continuity at a point.
Let's move on to the next property.


=== Continuity on an interval

This one is fairly easy to understand.
We just need to extend our previous _continuity at a point_ property to all of the points in some interval of our choosing,
which as usual we'll call $I$. The interval can be open, closed, or half-open.
We can apply the point continuity requirement to every point in the interval using the universal quantifier like this:

$
forall a:RR{a in I => lim_(x->a) f(x) = f(a)}
$
<prop:continuity_on_an_interval>

That's really all there is to it. The function $f$ must be continuous for every point $a$ in the interval $I$.


=== Differentiability at a point

A function, let's call it $f$ again, is _differentiable at a point_ if its _derivative_ exists at that specific point.
You may (or may not) recall from calculus that the derivative of a function is the limit of something called the _difference quotient_.
The difference quotient for our function $f$ at some point, let's call it $a$, is $(f(x) - f(a))/(x-a)$.
It's literally the ratio, or quotient, of two differences.
So for our derivative to exist at point $a$ we need the limit of the difference quotient to exist.
Here's how we write the existence statement, perhaps not surprisingly, using the existential quantifier:

$
exists L:RR{lim_(x->a) (f(x) - f(a))/(x-a) = L} #`// f is differentiable at a point a.`
$
<prop:differentiability_at_a_point>

I'll mention here that limits if they exist are unique, but that's a discussion for another day.


=== Differentiability on an interval

Just like we did with continuity, we're going to extend the point version of the differentiability property to all of the points
in an interval $I$. Just like before, the interval can be open, closed, or half-open.
And, as you might expect, we're going to use the universal quantifier again like this:

$
forall a:RR{a in I => exists L:RR{lim_(x->a) (f(x) - f(a))/(x-a) = L}}
$
<prop:differentiability_on_an_interval>

In words, the function $f$ must be differentiable for every point $a$ in the interval $I$.


=== Making things more readable with macros

The two properties that we're going to be using in the next section are
_continuity on an interval_ and _differentiability on an interval_.
You may be thinking that those properties are a bit unwieldy, especially if we want to use them in our preconditions.
Also, the statements by themselves just look like a bunch of code and don't really give you any clue as to their purpose.
So what can we do?
Well, we can borrow an idea from programming and package each of these complicated statements into a nice,
concise package called a _macro_.
Technically, we'll use something called a _predicate macro_, which is called that
because it's a macro that wraps up a mathematical statement containing a predicate.

Here's how we bundle our properties as macros:

$
"cont"[f,I] := forall a:RR{a in I => lim_(x->a) f(x) = f(a)} \
"diff"[f,I] := forall a:RR{a in I => exists L:RR{lim_(x->a) (f(x) - f(a))/(x-a) = L}}
$

The $:=$ operator is used to define the macro.
The macro name and any parameters go on the left side of the $:=$ symbol, whereas the statement goes on the right.
The expression on the right is often called the _body_ of the macro, especially in programming books.
When you're ready to use the macro in a larger statement like Taylor's theorem, you _call_ it
by writing its name followed by any required arguments as a comma separated list inside square brackets.
Behind the scenes, the macro is _expanded_, meaning that the name and arguments are replaced by the full statement
with any parameters replaced by the arguments you provided on the call.

Let's say we wanted to state that the sine function is differentiable over the open interval from zero to $pi$.
Here's how you do that:

$
"diff"[sin, (0,pi)]
$

This is of course a true statement.
Here is what the macro call looks like after expansion:

$
forall a:RR{a in (0,pi) => exists L:RR{lim_(x->a) (sin(x) - sin(a))/(x-a) = L}}
$

Let's look at a few more examples:

$
& "diff"[sin', (oo,oo)]      && #`//` "Derivative of sine is differentiable over the reals." \
& "diff"[sin^((3)), (oo,oo)] && #`//` "Third derivative of sine is differentiable over the reals." \
& "cont"[cos^((3)), (oo,oo)] && #`//` "Third derivative of cosine is continuous over the reals." \
& "cont"[ln, (0,oo)]         && #`//` "Natural log is continuous over the positive reals." \
& "diff"[e^x, (oo,oo)]       && #`//` "Exponential function is differentiable over the reals." \
$

The macro notational convenience will make the preconditions in the next section far more concise and readable.
And, if you forget the precise meaning of a macro, you can always return here to look at the statement in full.

Before we move on, here's one quick word of caution to consider when using macros.
These macros take arguments, right?
But don't confuse them with functions, because they're not the same thing.
Macros are simply abbreviations for complicated mathematical statements, whereas functions are full blown mathematical objects.
Macros are part of the language; functions are objects in the mathematical universe.


== Preconditions <ssec:preconditions>

So now that we have a reasonable understanding of what it means for a function to be continuous and differentiable,
both at a point and over a whole interval, we are ready to explain the preconditions that must exist
for the main statement of Taylor's theorem to be applicable.
By the way, I'm just going to state the preconditions without proof, just like everything else in this paper.

We're going to set up, or _define_, a couple of small intervals on the real line and tie each precondition to one of those intervals.
The preconditions of course will be properties of various objects mentioned in Taylor's theorem.

For the preconditions of Taylor's theorem, we're going to take a minimalist approach
and pick the absolute smallest possible intervals that will work.
When using Taylor's theorem to actually build an approximation for a specific function,
you are free to pick a larger interval, as long it encompasses the two intervals in the theorem,
and doing so often works out to be very convenient as we shall see later.

Ok, so the two intervals we're going to tie our preconditions to are the closed interval $[c|x]$
and the open interval $(c|x)$.
Recall the vertical bar inside parens and square brackets is our adopted notation to represent _unordered_ intervals.
We need unordered intervals because we don't know if $x$ is greater than or less than $c$.

There are exactly two preconditions and each one is tied to one of the intervals.
The first precondition emerges from the Taylor polynomial and is tied to the closed interval $[c|x]$.
The second one comes from the remainder function and is tied to the open interval $(c|x)$.

Let's talk about the *first* precondition.
Recall that the Taylor polynomial, which we introduced in @eq:taylor_polynomial, contains derivatives of the function $f$
evaluated at the center $c$ in its coefficients.
In fact, the Taylor polynomial coefficients start with the zero#super[th] derivative and go up to the $n$#super[th] derivative.
Of course the zero#super[th] derivative is not really a derivative at all; it's just $f$ itself.
All of these derivatives must exist on the closed interval $[c|x]$, and they all need to be continuous.
If we say a function is differentiable on some interval $I$, then we're saying its derivative exists on $I$.
Now it turns out that if a function is differentiable on some interval $I$, it is also continuous on $I$.
In other words, differentiability implies continuity.
We can write this idea mathematically like this:

$
"diff"[f, I] => "cont"[f, I]
$

So for every derivative except the very last one, continuity is implied, but for that last ($n$#super[th]) derivative,
we're going to need to state the continuity property separately.

Here's how we write the full precondition:

$
forall k:NN{k <= n-1 => "diff"[f^((k)), [c|x]} and "cont"[f^((n)), [c|x]
$
<prop:precondition_taylor_polynomial>

Remember $n$ represents the degree of the Taylor polynomial, so here we're saying that all of the functions
from $f^((0))$ up to and including $f^((n-1))$ are differentiable which means that the derivatives $f^((1))$ up to $f^((n))$ all exist.
Additionally, on the right side of the *and* operator, we're saying that the $f^((n))$ itself is continuous.

Now there is a fancy way of saying this exact statement that is widely used in mathematics.
You can write it like this:

$
f in C^((n))([c|x])
$

This says that the derivatives $f^((1))$ up to $f^((n))$ all exist and are all continuous,
which is exactly what we said in @prop:precondition_taylor_polynomial[statement].
You can think of $C^((n))([c|x])$ as a set of functions that all have the property
expressed in @prop:precondition_taylor_polynomial[statement].
The statement is pronounced as "$f$ is $k$-times continuously differentiable on an interval $[c|x]$".

Now let's tackle the *second* precondition.
Recall that the remainder function, which we introduced in @eq:remainder_function, contains the $(n+1)$#super[th] derivative of $f$,
this time evaluated at the _unknown_ value $z$.
This derivative must exist on the _open_ interval $(c|x)$, but it doesn't need to be continuous.
Here's how we write the second precondition:

$
"diff"[f^((n)), (c|x)]
$
<prop:precondition_remainder>

By saying that the $n$#super[th] derivative is differentiable we're guaranteeing that the next one in the chain,
that is the $(n+1)$#super[th] derivative, exists.
We're not saying that the $(n+1)$#super[th] derivative is continuous,
but that's fine because we don't need continuity for $f^((n+1))$ in this precondition.

Notice that we don't need to worry about the case when $x=c$, because $f$ evaluated at the center is equal to the Taylor polynomial
evaluated at the center, i.e. $f(c) = T_(n,c)(c)$.
We're only interested in the remainder, or error, _near_ the center not right on top of it.

Throughout this section I've been calling the requirements we place on $f$ in order for Taylor's theorem to work _preconditions_,
which makes sense and is suggestive of the purpose of these statements, but in general mathematical literature these kinds
of statements are mostly called _hypotheses_.


#pagebreak()
== Stating the theorem in full <ssec:full_theorem>

In the last section, I talked about the preconditions for the main part of Taylor's theorem,
which we wrote down in @thm:basic[statement].
At this point we have everything we need, preconditions and main statement, so let's throw it all into one giant statement.
We'll place the preconditions from the last section, plus the requirements for $x$ and $c$ on the left side of an _if-then_
statement, which you'll recall is represented by the $=>$ symbol.
Everything on the left side of $=>$ is connected by $and$ operators
because all of those statements need to be simultaneously true.
The existential statement on the right side of $=>$ is only in force if everything on the left is satisfied.
That's how _if-then_ statements work.

Fair warning: this statement is going to be big and complicated, but shortly we'll make a nice, pragmatic simplification.

Here's the full theorem:

#mono-math(<thm:full>)[
$
& forall n:NN \
& { \
& #h(2em) forall x:RR \
& #h(2em) { \
& #h(4em) c in I and x in I and x != c and f in C^((n))([c|x]) and "diff"[f^((n)), (c|x)] \
& #h(4em) => \
& #h(4em) exists z:RR \
& #h(4em) { \
& #h(6em) z in (c|x) and f(x) = T_(n,c)(x) + R_(n,c)(x,z)  \
& #h(4em) } \
& #h(2em) } \
& } \
$
]

Ok, so this latest version of our statement is certainly the most rigorous and minimalist form of Taylor's theorem.
Those very narrow preconditions that we just added emerge from the proof of Taylor's theorem.
However, it turns out that this very technical and tightly specified statement is not the most practical version
when it comes to figuring out polynomial approximations for the usual functions we encounter in mathematics.
In the next section we'll see how we can relax the preconditions to make a more pragmatic version of the theorem.


#pagebreak()
== A pragmatic version of Taylor's theorem <ssec:pragmatic_theorem>

The latest version of our statement from the previous section represents Taylor's theorem as it emerges from the proof.
However, if we look closely at it there is a problem.
Remember I said that the derivative $f^((n+1))$ had to exist on the unordered open interval $(c|x)$, but did not have to be continuous.
Well, that is certainly true, and in that case there will definitely be a $z$ such that $f(x) = T_(n,c)(x) + R_(n,c)(x,z)$.
Seems good, right? But what if there's a discontinuity in $f^((n+1))$ somewhere on the interval $(c|x)$?
Say $f^((n+1))$ shoots off to infinity somewhere on the interval.
If that happens, how could we find the maximum value of $f^((n+1))(z)$ over $(c|x)$? Well, we couldn't.
With the discontinuity landmine in there we'd be stuck.
In this situation, Taylor's theorem is technically still true, but it has lost its usefulness as a tool for approximation.
So what can we do?
Well, we can tweak the preconditions to require that $f^((n+1))$ is continuous over some interval that contains $x$ and $c$.

Let's rewrite the full theorem like this:

#mono-math(<thm:pragmatic>)[
$
& forall n:NN \
& { \
& #h(2em) forall x:RR \
& #h(2em) { \
& #h(4em) c in I and x in I and x != c and f in C^((n+1))(I) \
& #h(4em) => \
& #h(4em) exists z:RR \
& #h(4em) { \
& #h(6em) z in (c|x) and f(x) = T_(n,c)(x) + R_(n,c)(x,z)  \
& #h(4em) } \
& #h(2em) } \
& } \
$
]

In this new version of the theorem, we're still assuming $c in I$ and requiring that $x in I$,
but we've done away with the narrow requirements on the intervals $[c|x]$ and $(c|x)$,
and replaced them with the somewhat more general statement $f in C^((n+1))(I)$.
This general statement says that that $f^((n+1))$ is continuous over the entire interval $I$, so it definitely fixes the
discontinuity problem we were worried about.
There can be no discontinuity in $(c|x)$ because $(c|x)$ is a sub-interval of $I$.
Because $[c|x]$ and $(c|x)$ are both contained within $I$, this general statement takes care of our two tightly specified preconditions
from before.
As an added bonus, we also don't need to worry about whether $x$ is greater or less than $c$,
because in either case the interval between $x$ and $c$ is contained within $I$.
This new precondition is a little bit more demanding than the previous ones,
but it turns out that in most cases that won't matter and the new version of the theorem will be easier to use.
Indeed our new precondition _implies_ the two old ones, a fact that we can write mathematically like this:

$
& f in C^((n+1))(I) \
& => \
& f in C^((n))([c|x]) and "diff"[f^((n)), (c|x)] \
$

And this means our new pragmatic theorem implies the previous, more technical version.
If the preconditions of the new pragmatic theorem are satisfied then so are the preconditions of the technical one.

Ok, it's time to take Taylor's theorem out for a spin and build some polynomial approximations.


= Using Taylor's theorem <sec:using_the_theorem>

As I've already mentioned a few times, Taylor's theorem tells us that we can make a polynomial approximation of a function that we're
interested in computing values for, and that we'll have some remainder or _error_ left over
that represents the difference between the actual value of the function and the value of the Taylor polynomial at a particular point.
As a quick reminder, the remainder, or error function from Taylor's theorem was:

#restate(<eq:remainder_function>)

And don't forget that $z$ is just some number strictly between the center $c$ and $x$.

So given that we know we're going to have some error, we'll need a way to figure out just how large that error is.
Now, we can't know the exact value of the error, but we can know the worst case error for a specific Taylor polynomial.
This worst case value is called an _upper bound_ on the error.
It's going to be at least the maximum size of the error of the Taylor polynomial over our chosen interval,
but in most cases it will actually be larger than that.
So since we can calculate the upper bound on the error
we just need to decide how big of an error we're willing to tolerate for our particular use case.
For example, say we want to evaluate sine at $45 degree$ ($pi/4 " rad"$) and we're only willing to be off by 0.01 or less.
All we need to do is to adjust the degree of the Taylor polynomial until the upper bound on its error is 0.01 or less.

So how do we calculate this upper bound?
Simple. We use the _Remainder Estimation Theorem_, which is: 

$
forall z:RR {z in [c|x] => |R_(n,c)(x,z)| <= M/(n+1)! |x-c|^(n+1)}
$

This statement says that for any value of $z$ that we might pick in the interval $[c|x]$, the absolute value of the remainder
function is going to be less than or equal to that expression on the right of the inequality.
Now sometimes people don't even bother to include the $z$ and just give a form of the remainder function that is
assumed to be the maximum value over the closed interval $[c|x]$, which simplifies things quite a bit:

$
|R_(n,c)(x)| <= M/(n+1)! |x-c|^(n+1)
$

See how the $z$ is gone now.
The expression on the right is our upper bound.
The theorem says that the absolute value of our error will be less than or equal to the upper bound.
In textbooks, it's usually called the _Lagrange error bound_.
The absolute value is expressing that we don't really care if our error is high or low.
But what's that variable $M$ for?
It's a custom value that we pick for each calculation that has to be an upper bound on value of the
$(n+1)$#super[th] derivative of our function over the closed interval between $c$ and $x$.
Remember that the notation we are using for the closed interval between the center $c$ and $x$
when we don't know the relative sizes of the values is $[c|x]$.
Here's how we say all of that stuff about $M$ in mathematical language:

$
M >= sup_(t in [c|x]) |f^((n+1)) (t)|
$

That $sup$ function gives us the _least upper bound_ over the interval, so all we need to do is pick an $M$ that we know for sure
is going to be bigger than the least upper bound, which by the way is also known as the _supremum_ or _sup_.

Ok, let's try this for a couple of super famous functions, the sine function and the exponential function.
To approximate these functions we'll use Taylor polynomials centered at zero, which you'll recall are called Maclaurin polynomials.

The reason we don't use some value other than zero as the center is because doing so would require us to know the values derivatives of the
functions evaluated at the chosen non-zero center, which we don't know, so we would find ourselves in a kind of _chicken and egg_ situation.
One of the main reasons for building a Taylor polynomial in the first place is to make it easier, or even possible,
to compute the derivatives of a function, but with a non-zero center we need to evaluate those derivatives at the non-zero center
in order to build the Taylor polynomial. You see what I'm saying here I hope.
Anyway, long story short, we'll use zero as the center for our Taylor polynomials.
In other words, well use Maclaurin polynomials.

For both functions we'll say the largest error we're willing to accept is 0.01,
and we'll figure out how big the degree of the Maclaurin polynomial needs to be to get us that level of accuracy.


#pagebreak()
== Approximating the sine function <ssec:approximating_sine>

We'll take a guess that a degree 5 Maclaurin polynomial will be accurate enough.
Looking at the Remainder Estimation Theorem (RET) and the inequality for $M$,
we can see that we need the $5+1$#super[th] derivative of sine to figure out $M$.

The first six derivatives of sine are:

+ $cos$
+ $-sin$
+ $-cos$
+ $sin$
+ $cos$
+ $-sin$

Don't worry about where those derivatives come from for now. We'll talk about that later.

By the way, the degree 5 Maclaurin polynomial for sine looks like this:

$
(sin^((0))(0))/0! x^0 + (sin^((1))(0))/1! x^1 + (sin^((2))(0))/2! x^2 + (sin^((3))(0))/3! x^3 +
(sin^((4))(0))/4! x^4 + (sin^((5))(0))/5! x^5
$
<exp:maclaurin_polynomial_sine>

Notice that every even number derivative of sine is either positive or negative sine, and sine evaluated at zero is just zero,
so all of those even numbered terms drop out of the Maclaurin polynomial.
What's more the derivatives in the odd numbered terms are alternating positive and negative cosine, and cosine evaluated at zero is just 1,
so we end up with this Maclaurin polynomial:

$
1/1! x^1 - 1/3! x^3 + 1/5! x^5
$

Ok so the 6th derivative is $-sin$, and we know something about this function from trigonometry
or just from a geometric understanding of the unit circle.
We know the value of sine always lies in the range from $-1$ to $1$, so we know that $|-sin (x)| <= 1$, for all values of $x$.
The same is true for cosine too.
So it looks like 1 would be a good choice for $M$.
Besides $M$, the RET also calls for $x$, which we said we're going to use $pi/4$, and the center $c$ for which we chose $0$.
Let's plug all of that stuff into the right side of the RET:

$
& |R_(5,0)(x)| <= 1/(6)! |pi/4-0|^(6) \
& |R_(5,0)(x)| <= 1/720 times 0.78539816339^(6) \
& |R_(5,0)(x)| <= 0.23471415858 div 720 \
& |R_(5,0)(x)| <= 0.00032599188 \
$

Wow! That upper bound on the error is way smaller than the 0.01 that we originally said we were willing to tolerate as an error,
so we're in good shape over the interval from zero out to $pi/4$ and $-pi/4$

Let's see what happens if evaluate sine at $180 degree$ ($pi " rad"$).
This calculation will give us an upper bound on the error all the way from zero to $180 degree$.

$
& |R_(5,0)(x)| <= 1/(6)! |pi-0|^(6) \
& |R_(5,0)(x)| <= 1/720 times 3.14159265359^(6) \
& |R_(5,0)(x)| <= 961.389193575 div 720 \
& |R_(5,0)(x)| <= 1.33526276885 \
$

Hmm... not good enough and you can see why.
The value of $pi$ is greater than 1, so when we raise it to the 6th power we get a fairly large number.
Let's try cranking up $n$ all the way to 11.

$
& |R_(11,0)(x)| <= 1/(12)! |pi-0|^(12) \
& |R_(11,0)(x)| <= 1/479001600 times 3.14159265359^(12) \
& |R_(11,0)(x)| <= 924269.181523 div 479001600 \
& |R_(11,0)(x)| <= 0.0019295743 \
$

Much better, and well within our accuracy requirement.
You can see that doubling $n$ from 6 to 12 caused the factorial in the denominator to completely overwhelm $pi^12$ in the numerator
resulting in a nice, small error bound.

There's something else interesting here.
Notice that the error bound formula uses the _absolute value_ of $x-c$, so the error bound we got for $pi$ is the same one we'd get for $-pi$,
with the result that we have covered the interval $(-pi, pi)$. That's an interval of length $2pi$.
Since sine is a periodic function that repeats every $2pi$, this error bound works for the entire domain of sine,
the whole real line, $(-oo,oo)$. That's huge!
And what's more, cosine works in exactly the same way.


#pagebreak()
== Approximating the exponential function <ssec:approximating_exponential>

Ok so what's the story with a non-periodic function like the exponential function, $e^x$.
Well, one thing we know about the exponential function is... it's exponential.
Yeah, so getting a an upper bound over the entire real line is going to be impossible. No surprise.

Again, we'll take a guess that a degree 5 Maclaurin polynomial will be accurate enough for our purpose.
Looking at the Remainder Estimation Theorem (RET) and the inequality for $M$,
we can see that we need the $5+1$#super[th] derivative of sine to figure out $M$.

The derivatives of $e^x$ are all just $e^x$, so that makes things much easier when choosing a value of $M$.

I'm going to temporarily switch to the $exp$ form of the exponential function in the Maclaurin polynomial
so that the derivatives don't look weird.

The degree 5 Maclaurin polynomial for the exponential function looks like this:

$
& (exp^((0))(0))/0! x^0 + (exp^((1))(0))/1! x^1 + (exp^((2))(0))/2! x^2 + (exp^((3))(0))/3! x^3 + \
& (exp^((4))(0))/4! x^4 + (exp^((5))(0))/5! x^5
$

We said all of those derivatives are just $e^x$, or as we just wrote it, $exp(x)$, and each one is evaluated at zero, i.e. $e^0$, which is just 1,
so our polynomial ends up like this:

$
1 + x + x^2/2! + x^3/3! + x^4/4! + x^5/5!
$

Let's see what happens when we use the RET to bound the error for $x=3$.
Since $e$ is approximately 2.718, we can use $3^3 = 27$ for our value of $M$.

$
& |R_(5,0)(x)| <= 27/(6)! |3-0|^(6) \
& |R_(5,0)(x)| <= 27/720 times 3^(6) \
& |R_(5,0)(x)| <= 27/720 times 729 \
& |R_(5,0)(x)| <= 27.3375 \
$

Well, that's definitely not good enough: 27.3375 is way bigger than our acceptable error of 0.01.
Let's try cranking up $n$ all the way to 11 again.

$
& |R_(11,0)(x)| <= 27/(12)! |3-0|^(12) \
& |R_(11,0)(x)| <= 27/479001600 times 3^(12) \
& |R_(11,0)(x)| <= 27/479001600 times 531441 \
& |R_(11,0)(x)| <= 0.02995586444 \
$

Close but still not quite there. Let's go one more.

$
& |R_(12,0)(x)| <= 27/(13)! |3-0|^(13) \
& |R_(12,0)(x)| <= 27/6227020800 times 3^(13) \
& |R_(12,0)(x)| <= 27/6227020800 times 1594323 \
& |R_(12,0)(x)| <= 0.00691289179 \
$

That's much better and well under our acceptable error of 0.01,
so a Maclaurin polynomial of degree 12 will give a good approximation for $e^x$ anywhere from zero to 3,
or for that matter from 0 to -3.

But what if we want to use the same Maclaurin polynomial for values larger than 3?
We'll talk about that in the next section.


== Approximating functions with larger values of x <ssec:approximating_larger_values>

So far we have looked at the error bounds for values of $x$ that are pretty close to the center.
For sine, we chose $pi$ as our farthest point from the center, and for the exponential function we chose 3.
That was all good and we were able to get decent error bounds for those values,
but what happens if we move even farther away from the center?
Well, in general the farther away we get from the center the larger the error bound gets
and the more terms we have to add in to our Maclaurin polynomial to compensate for the worsening accuracy.
Adding more terms means the degree gets larger and we'll end up having to deal with really large factorials and powers,
which means we'll have to compute huge numbers, so this approach is just not sustainable.

Let's see what the error bound looks like at $e^4$.
Since $M$ has to be larger than $e^x$ over the interval $[0,4]$ and $e$ is approximately 2.718,
we can use $3^4 = 81$ for our value of $M$.

$
& |R_(12,0)(x)| <= 81/(13)! |4-0|^(13) \
& |R_(12,0)(x)| <= 81/6227020800 times 4^(13) \
& |R_(12,0)(x)| <= 81/6227020800 times 67108864 \
& |R_(12,0)(x)| <= 0.87294039294 \
$

We've blown our error bound again just by going from $x=3$ to $x=4$,
and unfortunately this trend will continue as we get farther away from zero.

We were able to get around this problem with the sine function by exploiting its periodicity.
Sine has its particular, characteristic shape over the small interval $[-pi,pi]$
and it retains this exact shape over every other interval of length $2pi$ shifted right or left by $2pi$,
so we never needed to get more than $pi$ away from zero, and our error bound was good for the whole real line.

But the exponential function is not periodic, so what can we do in that case?
What if we do something similar to what we did with sine?
With sine we built the Maclaurin polynomial over a small interval, bounded the error over that small interval,
and then for all the other intervals away from zero we, well, we really didn't do anything to adjust because sine retains its shape,
so essentially we multiplied by 1.
For $e^x$, we could also bound the error over a small interval and then make an adjustment as we get farther from zero,
but this time we will need to actually do something other than multiplying by 1, i.e. nothing at all.

Let's explore this idea.
Say we rewrite the $x$ in $e^x$ like this:

$
x = k ln 2 + r quad "where k is an integer and" r < ln 2.
$

We broke up $x$ into a bunch of $ln 2$'s and a small number $r$.
With this rewrite $e^x$ will look like this:

$
e^(k ln 2 + r)
$

Which if you remember your rules of exponents, you'll recognize is just this:

$
e^(k ln 2) dot e^r
$

Let's do a little more rewriting using the rules of exponents.
We'll use the fact that if you raise $e$ to the natural log of something you just get back that something.
In other words, $e^(ln y) = y$, and in particular $e^(ln 2) = 2$. Using this fact we get:

$
e^(k ln 2) dot e^r = e^((ln 2) k) dot e^r = 2^k dot e^r
$

Now we've got something really useful, because powers of 2 are easy to calculate, especially on a computer,
and we said we'll make $r$ less than $ln 2$, which by the way, is just a constant, about 0.69315 actually.

Let's try an example. Say we want to calculate $e^10$, which is fairly far away from zero, and we want an accuracy of 0.01.
Our exponent is 10 and we need to split it up into $k * ln 2$ and $r < ln 2$.
To get $k$ we can simply divide 10 by $ln 2$, that is approximately 0.69315, and $r$ will be the remainder.
When we do the division we get $k=14$ and $r=0.2959$.
So now we need to calculate $2^14$, which is 16384, and $e^0.2959$.
To calculate the $e^0.2959$ part we use Maclaurin polynomial of degree 12.
At the end, we simply multiply the two numbers together, i.e. $e^0.2959 times 2^k$ to get the value of $e^10$.

Let's see what the error bound looks like for that degree 12 Maclaurin polynomial we've been using.
Since $M$ has to be larger than $e^x$ over the interval $[0,0.2959]$ and $e$ is approximately 2.718,
we can use $3^0.3 approx 1.4$ for our value of $M$. I've just used 0.3 instead of 0.2959 for the value of $x$.
Here's the error bound calculation:

$
& |R_(12,0)(x)| <= 1.4/(13)! |0.3-0|^(13) \
& |R_(12,0)(x)| <= 1.4/6227020800 times 0.3^(13) \
& |R_(12,0)(x)| <= 1.4/6227020800 times 1.594323 times 10^(-7) \
& |R_(12,0)(x)| <= 3.5844624 times 10^(-17) \
$

That is an astonishingly small error bound, and you can see why.
The value of $M$ we used, 1.4, is pretty small, and, because $r$ is less than one, when we raise to 13th power
the result is incredibly small.

It turns out that this super small error bound is a good thing because of what I'm about to point out.

The approach of splitting the $e^x$ into two factors, $2^k$ and $e^r$, and then multiplying them together is called _range reduction_,
because it reduces the range of our exponential function, in this case from $[0,e^10]$ to $[0,0.2959]$.
When we use range reduction, we bound the error on the smaller range.
However, at the end we have to multiply by $2^k$, and this _amplifies_ the error by a factor of $2^k$.
So is this amplification a problem? Well, not really. Our bound was so small that even multiplying by $2^14$, or 16384,
has a negligible effect.
Let's see that:

$
3.5844624 times 10^(-17) times 16384 = 5.8727832 times 10^(-13)
$

This is still an insanely small error bound.

Choosing different values for $x$ could in some cases result in $r$ being almost exactly $ln 2$, and this would be the largest
possible value of $r$ can get using our range reduction procedure.
So how large will the error bound get with $r = 0.69315$ for a degree 12 Maclaurin polynomial?
Let's take a look.

Since $M$ has to be larger than $e^x$ over the interval $[0,0.69315]$ and $e$ is approximately 2.718,
we can use $3^0.7 approx 2.2$ for our value of $M$. I've just used 0.7 instead of 0.69315 for the value of $x$.
Here's the error bound calculation:

$
& |R_(12,0)(x)| <= 2.2/(13)! |0.7-0|^(13) \
& |R_(12,0)(x)| <= 2.2/6227020800 times 0.7^(13) \
& |R_(12,0)(x)| <= 2.2/6227020800 times 0.00968890104 \
& |R_(12,0)(x)| <= 3.4230787 times 10^(-12) \
$

This is still an extremely small error bound and as a result the error amplification will still be negligible.

$
3.4230787 times 10^(-12) times 16384 = 5.60837214 times 10^(-8)
$

We have quite a bit of room here to evaluate the exponential function with even larger values of $x$,
and we can always fiddle with the numbers to keep $r$ in $2^k dot e^r$ small, so that most of the burden of the calculation
is shifted to calculating the power of 2.


= In the limit <sec:in_the_limit>

As we've seen Taylor's theorem is strictly a statement about the relationship of the polynomial approximation of a function to the remainder,
aka the error.
But, you've probably come across textbooks and other materials that talk about Taylor's theorem being involved in actually _defining_ functions
as Taylor series as opposed to just approximating them, especially the transcendental ones. So what's that all about?
Well, imagine what happens if you increase the degree of the Taylor polynomial without stopping, or as mathematicians say _without bound_.
If you do that, your _finite_ Taylor polynomial will turn into an _infinite_ Taylor series,
and you might hope that the remainder will shrink to a vanishingly small quantity and in fact, _in the limit_, all the way to zero.
If this does happen, you won't just have a polynomial approximation of the function;
you will have a Taylor series that actually _equals_ the function!
Real functions that do what we just outlined as the degree increases without bound are called _real analytic_.
That is, they can be represented exactly by a Taylor series.
But there's a catch of course. There always is, right?
In fact there are two catches, so let's go over those.

*Catch number one:* if we're going to crank up the degree of the Taylor polynomial without bound, i.e. turn it into a Taylor series,
we're going to need derivatives of the function for all of those terms.
In other words, the function must have _derivatives of every order_, or said another way, it must be _infinitely differentiable_.
In the previous section, we saw that was indeed the case for sine, cosine, and the exponential function.
In fact, it's the case for a lot of functions, but it's up to you to show that via a proof.
Here's the statement of the infinitely differentiable property which for convenience we'll package as a macro:

$
"idiff"[f,I] := forall n:NN{"diff"[f^((n)),I]}
$

A statement like this can usually be proven by _induction_. I won't go into the details here.

*Catch number two:* that Taylor series has to converge to an actual value for each $x$ in the interval $I$ that we're working with;
it can't just blow up,
and moreover, it has to converge to the value of the function at $x$, i.e. $f(x)$.
Said another way, the remainder function has to shrink to zero as the degree goes to infinity.
Let's write that as a mathematical statement, which again we'll set up as a macro:

$
& "converges"[f,I] := \
& forall c,x,z:RR{c in I and x in I and x != c and z in (c|x) => lim_(n->oo) R_(n,c)(x, z) = 0} \
$

Again, it's on you to show that this is the case in a proof.
As an an example, I'll show you how to prove or _demonstrate_ convergence for the exponential function $e^x$ at the end of this section;
it's actually not that difficult.
By the way, notice that we had to quantify $z$ because it appears in the remainder function.

If you can show that the two things we just discussed for a function $f$ over an interval $I$ are the case,
then you have established that the function $f$ does indeed equal its Taylor series everywhere over the interval $I$
and is consequently _analytic_ over $I$.
The basic analytic statement looks like this:

$
f(x) = sum_(n=0)^oo (f^((n))(c))/n! (x-c)^n
$

However, when we quantify all the variables, add in the necessary preconditions, and bundle everything as a macro for good measure,
the full statement looks like this:

$
& "analytic"[f,I] := \
& forall c,x,:RR{c in I and x in I and x != c => f(x) = sum_(n=0)^oo (f^((n))(c))/n! (x-c)^n} \
$

Putting all of this together we get a statement known as the _Taylor series representation theorem_,
which using our macros, we can write pretty concisely like this:

$
"idiff"[f,I] and "converges"[f,I] => "analytic"[f,I]
$
<thm:analytic>

In words, the theorem says that if a function is infinitely differentiable over an interval and
its Taylor polynomial remainder function converges to zero as $n$ grows without bound, then the function is analytic on that interval,
meaning it can be _written_ or _represented_ as a Taylor series over the interval.

As an aside, it's worth pointing out that many theorems in mathematics have form of the @thm:analytic[theorem].
That is, they have the form "if some annoying details are the case, then something interesting and useful is the case".
For example, a theorem might look something like this:

$
"detail_0"[f,I] and "detail_1"[f, I] and "detail_2"[f, I] => "interestingFact"[f,I]
$

If you have a theorem like this, you only need to show that the details on the left side of the conditional symbol, $=>$,
collectively known as the _antecedent_, are true in order to establish that the interesting fact to the right, known as the _consequent_,
is true. The _inference_ rule in the _predicate calculus_ that allows you to do this is called _modus ponens_.
Now if all of this feels like too much information, don't worry about it.
As I mentioned earlier, we're not going to be covering proofs in detail in this paper.

Before we move on, I just can't resist showing you that $e^x$ is indeed analytic because @thm:analytic[theorem] makes it very easy.

First job: show that $"idiff"[exp,RR]$.
Well, if you take a sneak peak at the next section you'll discover that the derivative of $e^x$ is just $e^x$,
which if you think about it means $e^x$ is infinitely differentiable. Ok, first job done.

Second job: show that $"converges"[exp,RR]$,
meaning the remainder function in Taylor's theorem for $e^x$ goes to zero as the degree $n$ goes to infinity.

Recall the remainder function was:

#restate(<eq:remainder_function>)

We'll use zero as the center and plug-in $e^x$ as our function.
Now because we know the derivatives of $e^x$ are all just $e^x$ our remainder function simplifies to this:

$
R_(n,0)(x, z) = e^(z)/(n+1)!x^(n+1)
$

And our convergence requirement simplifies quite a bit too:

$
& forall x,z:RR{x != 0 and z in (0|x) => lim_(n->oo) e^(z)/(n+1)!x^(n+1) = 0} \
$

To show this requirement is true we get to assume the stuff to the left of the conditional operator $=>$ and then use that stuff
to establish that the limit on the right is just zero.
Ok, because $z$ lies somewhere _between_ 0 and $x$ -- and both $x$ and $z$ can be negative by the way --
then we know this next statement is definitely the case:

$
e^z < e^(|x|)
$

So we can conclude:

$
|R_(n,0)(x, z)| < e^(|x|)/(n+1)!|x|^(n+1)
$

Well, the right side of the previous inequality is bigger than our remainder, so if it goes to zero as $n$ increases without bound
then our remainder definitely goes to zero.
So all we need to show is this:

$
& forall x:RR{x != 0 => lim_(n->oo) e^(|x|) (|x|^(n+1))/(n+1)! = 0} \
$

For each $x$, $e^(|x|)$ is essentially constant, but $|x|^(n+1)$ and $(n+1)!$ are going to grow like crazy as $n$ shoots off to infinity.
But which one grows faster?
Yes, the factorial in the denominator does, big time, so it's going to drag that limit down to zero and with it the remainder.
This conclusion is based on the well-known mathematical fact $lim_(n->oo)(a^n)/n! = 0$ for some fixed number $a$.

Second job done.
We have shown that $e^x$ is indeed analytic. Nice!


= But how do we get the derivatives? <sec:getting_the_derivatives>

We have one more loose end to tie up.
The Taylor (or Maclaurin) series for a given function $f$ needs the derivatives of $f$, $f'$, $f''$, and so on,
evaluated at the center $c$,
so a nagging concern you may have is if we're trying to define a function using a Taylor series, how do we know those derivatives beforehand?
I mean it seems like we have a chicken and egg situation here.
Let's say we're interested in defining the sine function as a Maclaurin series.
We need the derivatives of sine to build the series, but how do we get those without the definition of the function?
This is actually a pretty deep question that is related to an important and on-going debate in mathematics.
Is it ok to define a function without giving a way to evaluate it?
One faction of the mathematics community, the _constructivists_ say no, while another, the _platonists_, say yes.
We won't go too far down that philosophical rabbit hole here.
Suffice it to say we can in fact pin down the precise behavior of a function by stating enough properties about it
without ever giving a _constructive_ definition of it.


== Getting the derivatives of the sine function <ssec:getting_the_derivatives_sine>

For the sine function, we'll start with a _non-constructive_ definition which we'll use to get the derivatives.
Once we have the derivatives we'll build a _constructive_ definition using a Maclaurin series.
The way we'll get the initial non-constructive definition of the sine function is by making observations of a geometric model.
We'll use our observations to discover the properties we want the sine function to have.
The model we'll use is a point moving along the perimeter of a _unit circle_ at a fixed angular velocity.
A unit circle is just a circle of radius 1.
This may sound a bit like a physics problem, but in reality our model is entirely geometric and abstract.
The point rotating around the unit circle at a fixed velocity is kind of the _canonical model_ for trigonometric functions
and captures everything we need to know about them.

Take a careful look at the diagram in @figure:unit_circle_diagram.
You can see there is a point labeled $P$ on the perimeter of the unit circle.
The height of the point above the x-axis, $sin theta$, is what were interested learning about.
The horizontal distance to the point from the y-axis, $cos theta$, will also be important as we'll see shortly.

The point $P$ is defined by the red-colored _radial position vector_ labeled $arrow(r)$ pointing to it from the origin.
Now imagine that the point is rotating counterclockwise at constant angular velocity (usually called $omega$ in physics).
We'll choose an angular velocity of one radian/second because that will allow us to make the velocity vector
the same length as the position vector.
The purple-colored vector labeled $arrow(v)$ at tip of the position vector on the perimeter of the circle is the _tangential velocity vector_.
The tangential velocity vector represents the instantaneous linear velocity of the rotating point and it is perpendicular to
the position vector.
I've also redrawn the same velocity vector as a purple-colored vector with a dotted line repositioned so that its tail lies on the origin.
Looking at the repositioned velocity vector should convince you that it is indeed perpendicular to the radial position vector.

// Unit circle diagram.
#let unit-circle-diagram(debug) = cetz.canvas(length: 4cm, debug: debug, {
  import cetz.draw: *

  // Draw 2 x 2 grid.
  // grid((-2, -2), (2, 2), step: 0.2, stroke: gray + 0.32pt)

  // Draw axes.
  line((-1.5, 0), (1.5, 0), stroke: 0.8pt) // x-axis.
  line((0, -1.5), (0, 1.5), stroke: 0.8pt) // y-axis.

  // Draw axis labels.
  content((1.5, 0), [$x$], anchor: "west", padding: 0.1)
  content((0, 1.5), [$y$], anchor: "south", padding: 0.1)

  // Draw the unit circle.
  circle((0, 0), radius: 1, stroke: blue + 1.5pt, fill: rgb("3b82f615"))

  // Draw vector lines.
  // Note: rel causes angles and lengths to be calculated relative to the previous point (radial.1 in this case).
  // Note: radial.1 is the end-point of the radial vector line.
  let pi-rad = calc.pi * 1rad
  let angle-theta = pi-rad / 3
  line((0, 0), (angle-theta, 1), mark: (end: "stealth", fill: red), stroke: red + 1.2pt, name: "radial")
  content("radial.mid", $arrow(r)$, anchor: "west", padding: 0.05) // Radial vector label.

  line("radial.1", (rel: (angle-theta + pi-rad/2, 1)),
       mark: (end: "stealth", fill: purple), stroke: purple + 1.2pt, name: "tangential")
  content("tangential.mid", $arrow(v)$, anchor: "south", padding: 0.05) // Tangential vector label.

  line((0,0), (rel: (angle-theta + pi-rad/2, 1)),
       mark: (end: "stealth", fill: purple), stroke: (paint: purple, thickness: 1.2pt, dash: "dotted"), name: "orthogonal")
  content("orthogonal.mid", $arrow(v)$, anchor: "south", padding: 0.05) // Tangential vector label.

  // Draw sin and cos lines.
  // Note: |- drops a vertical line from the first point to the the horizontal line on which the second point lies, (0,0).
  // Note: -| extends a horizontal line from the first point to the the vertical line on which the second point lies, (0,0).
  line("radial.1", ("radial.1", "|-", (0, 0)), stroke: black + 1.0pt, name: "sin-line") // Vertical line.
  line("radial.1", ("radial.1", "-|", (0, 0)), stroke: black + 1.0pt, name: "cos-line") // Horizontal line.

  // Draw origin.
  circle((0, 0), radius: 0.03, fill: black, stroke: none)
  content((0, 0), [$O$], anchor: "north-east", padding: 0.15)

  // Draw point P at the tip of the radial vector.
  circle("radial.1", radius: 0.02, fill: black, stroke: none)
  content("radial.1", [$P$], anchor: "south-west", padding: 0.05)

  // Draw angle arc.
  arc((0, 0), anchor:"origin", start: 0rad, stop: angle-theta, radius: 0.3, stroke: 1pt + green.darken(20%))

  // 7. Draw callouts and labels.
  content((0.15, 0.1), $theta$) // Angle label.

  content("sin-line.mid", $sin theta$, anchor: "west", padding: 0.05) // Sine label.
  content("cos-line.mid", $cos theta$, anchor: "north", padding: 0.05) // Cosine label.

  line((-1, 1), (-0.7, 0.7), stroke: 0.6pt + gray)
  content((-1.5, 1.2), [Unit circle:\ $x^2 + y^2 = r^2$\ $r = 1$], anchor: "west", padding: 0.1) // Unit circle label.
})

// Render the unit circle figure.
#figure(unit-circle-diagram(false),
        caption: [Unit circle.]) <figure:unit_circle_diagram>

Of course $arrow(r)$ and $arrow(v)$ are not just static vectors.
They are vector valued-functions of the angle $theta$, so they are in fact $arrow(r)(theta)$ and $arrow(v)(theta)$.
This observation is important for the punch-line of this whole discussion.
The velocity vector-valued function is the derivative of the position vector-valued function.
In other words:

$
d/(d theta) arrow(r)(theta) = arrow(v)(theta)
$

And how do we differentiate a vector-valued function?
Easy! We take the derivative of each of its component functions. Differentiation for vector-valued functions is _defined_ this way.
In our model, we can see that the component functions of $arrow(r)(theta)$ are $cos theta$ and $sin theta$.
We defined it that way in our geometric model, so we can write the definition in mathematical language like this:

$
forall theta: RR{arrow(r)(theta) = vec(cos theta, sin theta, delim: "[")}
$

So now we know that the derivative of $cos theta$ is the first component function of $arrow(v)(theta)$ and
the derivative of $sin theta$ is the second component function of $arrow(v)(theta)$.
All we need now are the components of $arrow(v)(theta)$.

How do we get those components?
Well, because $arrow(v)(theta)$ is tangential to $arrow(r)(theta)$ for any angle $theta$, the two vectors are always perpendicular,
and it turns out there is a standard way to calculate a perpendicular vector.
If a vector has two components, say $a$ and $b$,
then the perpendicular vector of the same length has the components $-b$ and $a$, like this:

$
"For some vector" vec(a, b, delim: "[")", the perpendicular vector of the same length is" vec(-b, a, delim: "[")"."
$

By the way, this formulation comes from a result in linear algebra that says the _dot product_ of perpendicular vectors
is always zero, and you can see that the statement is true for our example perpendicular vectors in the following:

$
vec(a, b, delim: "[") circle.filled.tiny vec(-b, a, delim: "[") = (a times -b) + (b times a) = 0
$

Let's summarize all of the facts we've discovered so far from our geometric model in one statement like this:

$
d/(d theta) arrow(r)(theta) = vec(cos' theta, sin' theta, delim: "[")= arrow(v)(theta) = vec(-sin theta, cos theta, delim: "[")
$

And just like that, by matching the components of the vectors in the previous equation, we have the derivatives of sine and cosine.
We can see that $sin' theta = cos theta$ and $cos' theta = -sin theta$, and that's all we need to get all of the other derivatives:

$
& sin' theta = cos theta \
& sin'' theta = cos' theta = -sin theta \
& sin''' theta = cos'' theta = -sin' theta = -cos theta \
& sin'''' theta = cos''' theta = -sin'' theta = -cos' theta = sin theta \
& "... rinse repeat..."
$

Notice we did all of this without giving a way to calculate sine or cosine.

There's one last piece of the puzzle that's needed before we can build the Maclaurin series for the sine function.
We need to be able to evaluate the sine function and all of its derivatives at zero.
We can get those values by making two more observations from our geometric model.
First, when angle $theta$ is zero the height of point $P$ above the x-axis is zero, so we can confidently say that $sin 0 = 0$.
Second, when angle $theta$ is zero the horizontal distance of point $P$ from the y-axis is exactly 1, so we can say that $cos 0 = 1$.
Using these two observations and our derivatives we can evaluate all of the derivatives at zero, like this:

$
& sin 0 = 0 \
& sin' 0 = cos 0 = 1 \
& sin'' 0 = cos' 0 = -sin 0 = 0 \
& sin''' 0 = cos'' 0 = -sin' 0 = -cos 0 = -1 \
& sin'''' 0 = cos''' 0 = -sin'' 0 = -cos' 0 = sin 0 = 0 \
& "... rinse repeat..."
$

At last we have everything we need to build the Maclaurin series for sine.
Recall the definition for the Taylor series is:

#restate(<exp:taylor_series>)

The Maclaurin series just sets $c=0$, so it is:

$ sum_(n=0)^oo (f^((n))(0))/n! (x)^n $ <exp:maclaurin_series>

Recall we gave a Maclaurin polynomial for sine previously:

#restate(<exp:maclaurin_polynomial_sine>)

Our Maclaurin series for sine will be an infinite version of the polynomial, but notice that all of the even numbered
derivatives evaluated at zero are just zero, so they will all drop out.
Also notice that the odd numbered derivatives evaluated at zero alternate between 1 and -1.
What we end up with is this:

$
sin x = x/1! - (x^3)/3! + x^5/5! - x^7/7! + dots.c
$

And there you have it.
We took the non-constructive definition of sine derived from the geometric model and built a constructive Maclaurin series based definition.


== Getting the derivatives of the exponential function <ssec:getting_the_derivatives_exponential>

Unlike the sine function, the exponential function doesn't have a geometric interpretation, so we can't use a geometric model
to observe and define its properties mathematically like we did with sine.
So how do we get the derivatives?

Well, one way is to use a particular definition of the exponential function.
Mathematicians often define the exponential function as the unique function that is its own derivative.
In other words:

$
exp'(x) = exp(x) "or if you prefer" d/(d x) e^x = e^x
$
<eq:exponential_function_differential_form>

Couple that definition with the statement $e^0 = 1$, which seems perfectly reasonable, and you have everything you need to pin down
the exact behavior of $e^x$, including the derivatives, which come right out of the box.

But does this approach feel like cheating to you? Yeah, it does a bit, right?
Let's look at a different approach.

The exponential function originally came about when mathematicians started thinking about compound interest
and how interest accumulates for a given rate charged periodically, and being mathematicians they asked what happens
if the period shrinks to zero and we compound the interest continuously.
The two guys mostly credited with the early theory are Leonhard Euler and Jacob Bernoulli.
Euler came up with this definition for the exponential function:

$
e^x = lim_(n->oo)(1 + x/n)^n
$
<eq:exponential_function_binomial_form>

How can we get the derivatives of $e^x$ from this original definition?
Well, it turns out that's a pretty complicated process, which I won't try to do here,
but the good news is we can go directly to Maclaurin series, so let's do that instead.
Notice the Euler's definition is the limit of a _binomial_.
Now to expand a binomial we can always FOIL it, but once the power gets above 3 FOILing becomes very painful very quickly,
and the power of our binomial is not just large, it's infinite!
So instead we should use something called the _binomial theorem_ to expand our binomial.
The binomial theorem is this statement:

$
(a + b)^n = sum_(k=0)^n binom(n,k) a^(n-k) b^k
$
<thm:binomial>

Before going any further, I'll explain that weird symbol $binom(n,k)$, in case you're not familiar with it.
First and foremost, notice that it's not just a fraction in parentheses because there's no fraction bar.
It is called the _binomial coefficient_, and it's usually pronounced "n choose k".
All it is really is just a shorthand for an expression involving factorials.
Here is the definition:

$
binom(n,k) = n!/(k!(n-k)!)
$

The n-choose-k operator generates the rows of numbers in Pascal's triangle,
where $n$ references the row and $k$ is the position of the number in the row, starting from the left.
It turns out these numbers are exactly the coefficients of the terms in a binomial expansion.
The n-choose-k operator is also used to count the number of combinations of things like hands of cards.
It's used in a branch of mathematics called _combinatorics_ which is all about counting things.
You can do your own research on-line to get more comfortable with the idea.

Ok, let's plug in the $(1+x/n)$ binomial from Euler's definition into the binomial theorem and see what happens.

$
(1 + x/n)^n = sum_(k=0)^n binom(n,k) 1^(n-k) (x/n)^k
$

Notice that the 1 factor in each term just disappears because 1 raised to any power is just 1, so we end up with this:

$
(1 + x/n)^n = sum_(k=0)^n binom(n,k) (x/n)^k
$

Next, I'm just going to expand $binom(n, k)$ using the definition from earlier, so that we get this:

$
(1 + x/n)^n = sum_(k=0)^n n!/(k!(n-k)!) (x/n)^k
$

Ok, now let's work on the expression inside the summation:

$
n!/(k!(n-k)!) (x/n)^k = x^k/k! n!/((n-k)!n^k)
$

Now the $n!/(n-k)!$ bit can be rewritten like this $(n-0)(n-1)(n-2) dots.c (n-k+1)$, so we end up with this:

$
x^k/k! ((n-0)(n-1)(n-2) dots.c (n-k+1))/n^k
$

Notice that there are $k$ factors of $n$ on the bottom so we can divide each factor on the top by one of the $n$'s.
After doing that we get:

$
x^k/k! (1-0/n)(1-1/n)(1-2/n) dots.c (1-(k+1)/n)
$

So our full binomial expansion now looks like this:

$
(1 + x/n)^n = sum_(k=0)^n x^k/k! (1-0/n)(1-1/n)(1-2/n) dots.c (1-(k+1)/n)
$

All of these expressions have been for some particular $n$, could be 5, could be 10, whatever.
But Euler's formula says that $e^x$ is the _limit_ of the binomial expression as $n$ grows without bound all the way to infinity.
Look at those factors on the right $(1-0/n)(1-1/n)(1-2/n) dots.c (1-(k+1)/n)$ and ask yourself what will happen to them as
$n$ goes to infinity. That's right! They all just end up as 1.
So after all of that work our limit expression is just this:

$
lim_(n->oo)(1 + x/n)^n = lim_(n->oo) sum_(k=0)^n x^k/k!
$

That infinite series on the right is a Maclaurin series.
I mean we know it is because it has the exact structure of a Maclaurin series.
In particular, it's the Maclaurin series we got from Euler's compound interest
definition of the exponential function.
So the punch-line of all of this work is:

$
e^x = lim_(n->oo) sum_(k=0)^n x^k/k!
$
<eq:exponential_function_maclaurin_series>

We started with Euler's definition of the exponential function that essentially came out of the study of continuously compounded interest,
and, by using the binomial theorem, we were able to go directly to the Maclaurin series for the exponential function.
No derivatives were required along the way.

But wait there's more! Let me write out the first few terms of the Maclaurin series we just found for $e^x$:

$
1 + x + x^2/2! + x^3/3! + dots.c
$

Look at what happens if you differentiate that Maclaurin series term-by-term.
Yep, you get the same damn Maclaurin series back again.
What does that tell you?
Well, it tells you that the derivative of $e^x$ is just $e^x$
So we got those pesky exponential function derivatives after all. They're all just $e^x$.

Before we finish up this section, here's a little extra tidbit that you may find interesting.
You may have wondered why the exponential function is called _the_ exponential function.
After all, there are many exponential functions, $2^x$, $3^x$, $pi^x$, and on and on, so what makes $e^x$ so special?
Well, it's because of a property that comes right out of that very first definition of $e^x$
we gave back in @eq:exponential_function_differential_form.
If $e^0 = 1$ and $exp'(x) = exp(x)$ then the gradient of $e^x$ at $x=0$ is 1.
All exponential functions pass through the point $(0,1)$, but only _the_ exponential function has a slope of 1 at $x=0$.
That makes $e^x$ kind of special, perhaps even _natural_.


== Getting the derivatives of other functions <ssec:getting_the_derivatives_other>

You may be wondering if there is some kind of general procedure for getting the derivatives of a function,
or perhaps some other standard way to figure out the Taylor series of a function directly, like we did for the exponential function
in the previous section.
Unfortunately, no such general procedure exists;
the process for each function is bespoke and specific to the particular function.

The good news is you can often figure out the Taylor series for some function from previously known Taylor series.
Here's a super easy example. What's the Taylor series for $e^x^2$?
Well, we already know the Taylor series for $e^x$, so why not just plug-in $x^2$ everywhere we see $x$.
When we do that we get this:

$
e^x^2 = lim_(n->oo) sum_(k=0)^n x^(2k)/k!
$
<eq:exponential_polynomial_function_maclaurin_series>

Not bad! So the situation is not quite as grim as it first appeared, and we can use this trick
for a whole variety of other functions, like the trig functions for example, where we already know the Maclaurin series for sine and cosine.


= Conclusion <sec:conclusion>

When I started on this project I imagined writing a short paper, say 10 pages or so.
Let's recap everything we've learned.


// AI Disclaimer.
#v(1fr)
#line(length: 100%, stroke: 0.4pt + luma(200))
#v(4pt)

#text(size: 7.5pt, weight: "bold", tracking: 0.06em, fill: luma(60))[AI DISCLAIMER]

#set text(
  font: "Inter", // Or match your main body font
  size: 8.5pt,
  fill: luma(90),
)

I used no AI in the writing or editing of this paper.
You can probably tell by the complete lack of polish.
However, I did use AI, including ChatGPT and Gemini, to check or lookup various mathematical formulas and historical facts.
I mean who wouldn't -- it's just so convenient.
I also used AI to help with typesetting tasks in Typst, such as formatting this section.

#pagebreak()

// Place this where you want the bibliography rendered
#bibliography("main.bib")