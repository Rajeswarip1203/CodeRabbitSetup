# Copilot Review vs CodeRabbit Review

Use the same branch and PR for both tools.

## How to compare fairly

1. Commit the current project.
2. Push the branch to GitHub.
3. Open one PR.
4. Run GitHub Copilot Review on that PR.
5. Run CodeRabbit Review on the same PR.
6. Compare comments across these areas:

- correctness
- missing edge cases
- UI and accessibility feedback
- test suggestions
- actionable code changes
- noise vs useful findings

## What this sample is good for

This project is intentionally small, so differences are easier to notice.

- There is simple form validation.
- There is async state handling.
- There is user-facing UI state.
- There is no test coverage yet.

## Likely review differences to watch for

Copilot Review often helps with local code observations and general suggestions.

CodeRabbit is often stronger at PR-oriented review flow, change impact, and structured review comments across the whole diff.

The real result depends on:

- your PR size
- the exact prompts or review mode you use
- repository settings
- whether you add tests in a follow-up commit

## Good next step

Create a second PR that introduces a few realistic problems on purpose, for example:

- weak accessibility labels
- duplicated validation logic
- missing unit tests
- hard-coded strings
- a loading state bug

That usually makes the difference between reviewers much easier to see.
