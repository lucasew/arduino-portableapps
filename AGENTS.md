# Project Conventions

## General Directives
- **Tooling:** Use `mise` for all task execution. All tools must be pinned to specific versions (no "latest" or "lts").
- **Error Handling:** Never leave empty catch blocks. All unexpected errors must be funneled through a centralized error-reporting function (e.g., `reportError`), which should be Sentry-aware if applicable.
- **Dependencies:** Never downgrade dependencies unless explicitly requested.

## Scripting Rules
- **Batch Scripts Exit Codes:** Use `exit /b 1` instead of `exit` in batch files to prevent unexpectedly closing the caller's console session.
- **Piped Output:** Never run scripts directly from piped output (e.g., `curl | sh`). Download them to a temporary location first.

## Structure & Architecture
- Enforce directory structure: group by domain and responsibility, not by file type.
- Things that change together should live together (colocation).
- Apply design patterns where appropriate and reduce complexity.

## Operational Memory
- `setup.bat` -> Entrypoint for setting up the PortableApps format.
- `App/AppInfo/` -> Contains metadata and configuration for the Portable App launcher.
- `App/arduino/` -> Expected location for the extracted Arduino executable.
- `.github/workflows/autorelease.yml` -> CI/CD pipeline definition.
