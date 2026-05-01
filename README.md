# Navigation Challenge — v1.0

**Date:** 01.05.2026

---

## What I built

A small SwiftUI navigation sandbox built to understand how `NavigationStack` works with programmatic navigation.

The app allows infinite navigation between views, with each level aware of its position in the stack. I also implemented a manual system to track active levels alongside the navigation path.

---

## What works

- Programmatic navigation using `NavigationPath` — views are pushed from code, not just from user taps
- Manual level tracking with a separate array kept in sync with the path
- Custom Back button in the toolbar that updates both the path and the levels array
- "Home" button that resets everything at once, no matter how deep in the stack you are
- Active levels list with highlight on the current level
- Default Back button hidden and replaced with a manually controlled one

---

## What I learned in practice

- The difference between classic `NavigationLink` and value-based `NavigationLink` — why the classic one creates views eagerly and how to avoid it
- How `navigationDestination` works and why it's kept separate from the link
- What `NavigationPath` is and when to use it instead of a simple `[Int]` array
- How to manually keep multiple data sources in sync during navigation
- `@State` on arrays and why it matters for the UI to update correctly

---

*Part of the 100 Days of SwiftUI journey — Paul Hudson*
