# Developer & Agent Conventions

This document outlines conventions and operational guidelines for this repository to ensure quality, consistency, and alignment with the project's goals.

## Rules & Constraints

- **PortableApps Format:** This repository uses the PortableApps.com format. Do not merge or remove sparse directories if they are required by this packaging convention (e.g., `App/` and `App/AppInfo/`).
- **Batch Scripts:**
  - Always use `exit /b 1` instead of `exit` in batch files when handling errors. This prevents unexpectedly closing the caller's console session.
  - Implement centralized error handling using a dedicated subroutine (e.g., `call :ErrorHandler`) to avoid duplicating UI or error-exit code.
- **Error Handling:** Never leave empty catch blocks in any language or framework. All unexpected errors must be funneled through a centralized error-reporting system.
- **No Downloading/Committing Artifacts:** Never commit tooling, bootstrap, or download artifacts (such as `install-mise.sh` or downloaded executables) to the repository. The execution environment blocks running scripts directly from piped output (e.g., `curl | sh`), so ensure scripts are downloaded to a temporary location (e.g., `/tmp/`) before execution if required during CI/local runs.

## Tooling & CI

- Use `mise` for all task execution and pin all `mise` tools to specific versions (never use 'latest' or 'lts').
- In `mise.toml`, tasks like `install`, `test`, and `codegen` must only depend on wildcards (e.g., `test:*`). The `ci` task must depend on `lint` and `test`.
- Maintain exactly one GitHub Actions workflow at `.github/workflows/autorelease.yml` executing: install, codegen, PR on diff, CI, conditional release, and conditional artifacts.

## Pull Request Requirements

- Each Pull Request must include the following sections:
  - Assumptions
  - Alternatives Not Chosen
  - How To Pivot
  - Next Knobs
- **PR Title Prefixes:**
  - `🛠️ Refactor: [Description]` (Max 20 files / 520 lines)
  - `🧹 Janitor: [brief description]` (Max 16 files / 280 lines)
  - `🛟 Arrumador: [Description]`
  - `📝 Docs: [Description]` (for documentation changes like this)

## Architecture Map

- `setup.bat` -> Bootstrapping and setup logic (extracts version, writes portable config).
- `App/AppInfo/` -> PortableApps.com app metadata.
- `App/AppInfo/Launcher/Arduino.ini` -> PortableApps configuration for the launcher (`_JAVA_OPTIONS` override to map user profile).
- `App/arduino/` -> Expects the official `arduino.exe` portable binaries to be placed here.
