# Git Release Verifier

A Bash-based pre-release verification tool that validates deployment readiness using native Git commands and exit-code-driven logic.

## Purpose

Simulates real-world release validation in a DevOps/SRE environment without relying on CI/CD pipelines or cloud services.

## Features

- Validates execution from release branch
- Ensures clean working directory
- Detects latest production tag
- Displays deployment delta
- Prevents no-op releases
- Uses exit codes for automation readiness

## Tech Stack

- Git CLI
- Bash
- Local repository simulation

## Rollback Strategy

Rollback is achieved by redeploying a previously tagged stable version or using git revert for safe history correction.

## Future Enhancements

- CI/CD integration
- Branch protection rule enforcement
- Automated tag creation
- Integration with GitHub Actions

---

Author: Pragya Singh
