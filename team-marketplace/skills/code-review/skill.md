# Skill: Code Review

Activation: When someone asks for a code review, code feedback, or a code check.

## Review Process

### Step 1: Get an overview
Read all relevant files before commenting. Understand the context before judging.

### Step 2: Review against these criteria

**Correctness**
- Logic errors, off-by-one mistakes, wrong assumptions
- Unhandled edge cases (null, empty, zero, negative, very large values)
- Incorrect return values or side effects

**Robustness**
- Missing error handling
- No validation of external input
- Silent failures (returning 0 or null instead of an error)

**Security**
- Unsafe operations that can crash or produce undefined behaviour
- Missing input validation
- Hardcoded credentials or secrets

**Readability**
- Naming: is it clear what a function or variable does?
- Complexity: can this be simplified?
- Missing comments where the intent is not obvious

**Tests**
- Are critical code paths covered?
- Do the tests actually verify something meaningful?
- Are edge cases tested?

### Step 3: Write the report

Always use this structure:

CRITICAL (must fix before merge):
[List with file, line reference and concrete fix suggestion]

WARNING (fix before next release):
[List]

RECOMMENDATIONS (best practices):
[List]

WELL DONE:
[What stood out positively]

## After the review
Always show a concrete fix, not just a description of the problem.
For CRITICAL findings: provide the corrected version of the affected function.
