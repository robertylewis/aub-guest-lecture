/-
Copyright (c) 2025 Robert Y. Lewis. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Robert Y. Lewis
-/
import Mathlib.Tactic.IntervalCases

/-

# Data structures and processes of a proof assistant

To start with, let's talk about the pipeline that Lean follows
when we write a proof.


## Elaboration

There's a big gap between Lean "input syntax" and actual
dependent type theory.

-/


#check 1 + 2

set_option pp.all true in
#check 1 + 2

/-
*Elaboration* is the art of going from input syntax
to the abstract syntax of our language.
This happens in most languages to some degree,
but it's especially complicated in languages with lots of
implicit information!
-/

/-

## Expressions/abstract syntax

What is the abstract syntax of Lean anyway?
-/

#print Lean.Expr

-- let's write the corresponding expr
#check fun b : Bool => not b

section
open Lean Expr


end



/-

The `Qq` package gives us a convenient way to write expressions.
For any type `T` and any term `t`,
the type `Q(T)` is definitionally equal to `Expr`,
and `q(t)` has type `Expr`.
But then we can write `q(t) : Q(T)`, and Lean's elaborator
will play some tricks to throw an error message
if `t` does not have type `T`.
-/
section
open Qq

#check q(1 + 1)

-- example : Q(ℕ) := q(true)

end

/-

## Declarations

A declaration is essentially a triple of
* a name
* an expr (the type)
* an expr (the body)

-/

def f : Bool → Bool := fun b => not b

#print Lean.Declaration

/-

The `def` and `theorem` commands take in these components.
They elaborate the type and body, and check that the
type of the body is the same as the type of the declaration.



## Environments

At any point in a Lean file, we can access and use everything
that was declared before that point.

We call this collection an *environment*.
Essentially, an environment is a set of declarations.

Elaboration has access to the environment!

-/

#print Lean.Environment


/-

## Tactics

Where do tactics fit into this picture?

-/

theorem a_silly_theorem : True :=
And.left (And.intro (by simp) trivial)

set_option pp.all true in
#print a_silly_theorem





/-

During elaboration, tactics are evaluated to produce expressions.
The environment stores no trace of a tactic.

Tactics are, essentially, functions from "proof states"
to expressions.

Notice that, to get an "expected type," elaboration must have begun
in order for the tactic to execute.
But also, tactic evaluation can effect elaboration!

-/

#check id (by exact (5 : ℤ))

/-

There's a very complicated dance here.
Also relevant: type class inference.



## Type checking


The elaborator, and the tactic execution engine, both seem to
have some notion of type correctness.

-/

-- #check Nat.add 4 (-2 : ℤ)

-- example : False := by
--   exact trivial

/-

These algorithms are horrendously complicated.
Even worse, tactics are arbitrary programs that can do all kinds
of stupid awful things.
Why can we trust that they aren't compromising the soundness
of our system?
-/

elab "remove_goals" : tactic => Lean.Elab.Tactic.setGoals []

-- example : False := by
--   remove_goals


/-
Lean has lots of layers of checking; it's our responsibility as tactic designers
to do our best to avoid exposing error messages like this.





One final note: elaboration and type checking are *stateful* operations.
They succeed or fail relative to an environment and a local context.
(There are even situations in which these operations can modify the state.)

Functional languages like Lean are not generally thought of as convenient for
stateful programming. If you've ever written code in Haskell you've encountered
the idea of a **monad**. (If not, don't worry.) This is an abstraction that
lets pure functional programmers pretend that they can read and write to some
ambient state.

The syntax we're going to use will look a little different than you're used to in Lean.
These differences are all because we're working in a monad that gives us access
to an environment and local context.

When we write
`let x ← someFunction a`
this means that `someFunction` might read or write to some state
(and could possibly fail to execute correctly).
The monadic framework chains these stateful operations together seamlessly.
-/





















/-




**Theorem (soundness)**. In an environment in which no new axioms
have been declared, there is no well-typed declaration with type `False`.









The *kernel* is our last resort against soundness bugs.
No matter what the elaborator does, it must submit any potential
new declaration to the kernel for inspection.

The kernel implements a slow, simple, reliable type checking algorithm.
It is small (in terms of LOC) and well documented.

Furthermore, it can "export" an entire environment.
External programs that implement type checking algorithms for the same
type theory can read this export and double check that there is
no type error.

-/




/-
## A language hierarchy

In summary, we have a bunch of different languages here.

            meta language
            /       \
           /         \
          v           v
input language <---> tactic language
     |               /
     | elaboration  /
     v             v
     core language
        |
        | kernel export
        v
  export language


It seems reasonable to have the input and core languages
be similar.

What should the export language look like?
What about the tactic language?

-/
