# Mogami Standards

This repository contains the shared standards, architecture documentation, and development guidelines for the Mogami x402 ecosystem.
It serves as the **single source of truth for engineering conventions** used across all Mogami repositories.
The goal is to ensure that both **developers and AI agents** can understand the structure, rules, and contracts of the system.

## What lives here

This repository contains:

- Architecture documentation of the Mogami platform
- Cross-repository contracts and conventions
- Java / Spring Boot development guidelines
- Naming and design conventions
- Coding and review checklists
- AI agent instructions and reusable prompts
- Development playbooks (refactoring, migrations, releases)

## What does NOT belong here

This repository does **not contain source code** of Mogami components.

Actual implementation lives in repositories such as:

- `x402-commons`
- `x402-java-client`
- `x402-spring-boot-starter`
- `x402-facilitator`
- `x402-examples`

## Why this repository exists

Mogami is a **multi-repository platform**.

Without a shared reference:

- architectural knowledge becomes implicit
- conventions drift across repositories
- AI agents lack the context required to operate safely

This repository provides that shared context and is designed to be readable by both **humans and AI coding agents**.