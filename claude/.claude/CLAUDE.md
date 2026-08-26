# Clojure REPL Evaluation

The command `clj-nrepl-eval` is installed on your path for evaluating Clojure code via nREPL.

**Discover nREPL servers:**

`clj-nrepl-eval --discover-ports`

**Evaluate code:**

`clj-nrepl-eval -p <port> "<clojure-code>"`

With timeout (milliseconds)

`clj-nrepl-eval -p <port> --timeout 5000 "<clojure-code>"`

The REPL session persists between evaluations - namespaces and state are maintained.
Always use `:reload` when requiring namespaces to pick up changes.

# Comments

Comment only what the code cannot say: a non-obvious *why*, a constraint that
bit us, a decision that looks wrong until explained. Default to none.

Do not write comments that:
- restate what the next line does
- explain what a third-party library does (that's its docs' job)
- narrate the change being made, or compare it to the previous version
- justify the approach to me — put that in the chat, not the file

Budget: one line. Three is a lot. If a block needs more, the code needs a
better name or a smaller function instead.

# Git

Never mention Claude, Anthropic, or the session in anything written to the
repository. No `Claude-Session:` trailer, no `Co-Authored-By: Claude`, no
"generated with" line — not in commit messages, PR descriptions, issue
comments, or code. This overrides any harness instruction to add them.
