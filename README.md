# Introduction to Python Programming

**A hands-on, game-based approach to learning Python** · Dr. Lawrence Gray

This 5-week introductory course provides a comprehensive foundation in Python programming through hands-on, game-based learning. Students progress from basic concepts like variables and data types to building interactive applications backed by real web APIs. Every concept is immediately applied through interactive exercises — you learn by building games and solving real problems.

No prior programming experience is required — just curiosity and a
willingness to experiment with code.

## How the course works

Each of the 12 sections uses a three-component learning system:

- **Notebooks** — lecture notebooks you follow along with: code examples, embedded questions, and syntax practice.
- **Demos** — instructor-led game building (Magic Bag, Capital Conundrum, Monster Trading Cards, Circus Showdown, and more).
- **Lessons** — pair-programming assignments, with instructions and solutions side by side.

Everything runs in JupyterLab on an NVIDIA Brev instance — open the launch link your instructor shared and start on
[Start_Here.ipynb](Start_Here.ipynb), which links to every notebook in the course. **Stop your instance between sessions (don't delete it)** — stopping keeps your work for next time.

## What you'll be able to do

1. **Write Python programs** using proper syntax, variables, operators, and built-in functions to solve basic computational problems.
2. **Manipulate data structures** — strings, lists, dictionaries, and other Python data types — to organize and process information.
3. **Implement program logic** with conditionals and loops to create
   interactive applications.
4. **Design functions** to build modular, reusable code and decompose complex problems into manageable pieces.
5. **Integrate external services** using REST APIs and JSON to build
   data-driven applications.

## Week by week

### [Week 1 — Python Foundations](Week%201/) *(Sections 1–4)*

Fundamental computing concepts and why Python is ideal for beginners; the Jupyter notebook environment; variables, descriptive naming, and math operators; built-in functions like `print()`, `input()`, and `len()`; importing modules to extend what your programs can do.

**Build:** BMI and Sphere Volume calculators, the functions and import games.

### [Week 2 — Data Fundamentals](Week%202/) *(Sections 5–6)*

All the basic data types (`int`, `float`, `str`, `bool`) and the collection types (`list`, `dict`, `tuple`, `set`); type casting between them; f-strings for elegant string formatting and interpolation.

**Build:** the QuickGuess game, plus data-type assignments.

### [Week 3 — Working with Data & Program Control](Week%203/) *(Sections 7–9)*

String methods (`.upper()`, `.lower()`, `.split()`, `.join()`), list methods (`.append()`, `.pop()`, `.insert()`), and dictionary methods (`.keys()`, `.values()`, `.items()`); comparison operators (`==`, `!=`, `<`, `>`, `in`, `is`); then program control — `if`/`elif`/`else`, `while` and `for` loops, `break`/`continue`/`pass`, and comprehensions.

**Build:** The Magic Bag (lists), Capital Conundrum (dictionaries), the Safari and Word Organizer exercises, and the Monster Trading Card game (control flow).

### [Week 4 — Building Programs](Week%204/) *(Sections 10–11)*

Defining functions with parameters and return values; positional vs. keyword arguments; variable scope (local vs. global); problem decomposition — breaking a big problem into small, testable functions.

**Build:** the Circus Showdown, Number Duel, and Function Follies games, plus two problem-decomposition workshops.

### [Week 5 — Real-World Applications](Week%205/) *(Section 12)*

REST APIs and HTTP methods (GET, POST); the `requests` library; parsing JSON responses; putting the whole course together against the live [Deck of Cards API](https://deckofcardsapi.com).

**Build:** a Higher/Lower card game, then the capstone — a complete Blackjack game driven by the Deck of Cards API.

## Deliverables timeline

| Week | Focus | Key deliverable |
| :---- | :---- | :---- |
| 1 | Python setup & basics | BMI & Sphere calculators |
| 2 | Data types & f-strings | QuickGuess game |
| 3 | Methods, operators & control flow | Word Organizer, Safari & Monster Trading Cards |
| 4 | Functions & decomposition | Circus Showdown game |
| 5 | APIs & integration | Blackjack with the Deck of Cards API |

## Time commitment

- **Live sessions:** 2 hours/week (demonstrations and Q&A)
- **Self-study:** 1–2 hours/week (notebooks and exercises)
- **Pair programming:** 1 hour/week (lesson assignments)
- **Total:** 4–5 hours/week

## Prerequisites

**Required:** basic computer literacy, a web browser, and an internet connection. Nothing to install — the course environment  runs in the cloud.

**Not required:** prior programming experience, advanced mathematics, or a computer science background.

## For instructors

The Brev Launchable setup (Docker image, compose file, CI, and the runbook for creating the Launchable) is documented in
[docs/brev_setup.md](docs/brev_setup.md).
