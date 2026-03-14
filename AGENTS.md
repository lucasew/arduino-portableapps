# Agents.md

This file documents operational memory, layout conventions, and coding rules for the project. Read this file before planning changes.

## Directory Structure and Conventions
- `App/` -> Contains portable app metadata, executable wrappers, and the core software (e.g., Arduino).
- `Data/` -> User-specific data directory (often created/symlinked on setup).
- **Rule:** Sparse directories should be merged unless required by a framework or specific packaging convention (like PortableApps.com format, which requires `App/AppInfo/`).

## Coding Rules
- **Batch Script Exit Codes:** Always use `exit /b 1` instead of `exit` in `.bat` or `.cmd` files. This prevents unexpectedly closing the caller's console session on error.
- **Centralized Error Handling:** All errors (e.g. missing dependencies, lack of admin privileges) must be funneled through a centralized error-reporting function or subroutine (like `:ErrorHandler` in batch scripts). Do not silently fail or swallow errors. Do not duplicate error display logic (like `color 47` and `pause`) across the script.
- **Tooling (mise):** Use `mise` for all task execution and pin tools to specific versions in `mise.toml`. Never use `latest` or `lts`. The `ci` task must depend on `lint` and `test` using wildcards.
- **PR Titles:**
    - Refactoring: `🛠️ Refactor: [Description]`
    - Janitor: `🧹 Janitor: [brief description]`
    - Arrumador: `🛟 Arrumador: [Description]`

## Instructions for Refactoring Agent
- **Extraction Changes (Extract Method/Class):** Require academic justification (e.g., citing Fowler, Martin).
- **Positional Changes:** Require a clear rationale for the improved layout.
- **No Artifacts in Commits:** Never commit bootstrap scripts (`install-mise.sh`), downloaded binaries, or equivalent generated executables.
