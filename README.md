# Payment Reliability Lab

Hands-on reliability and observability case study reproducing a real payment incident involving duplicate withdrawals and incorrect retry semantics.

The project starts from a simple synchronous payment flow and evolves through incident reproduction, root-cause remediation, observability, event-driven architecture, cloud-service emulation, and optionally Kubernetes.

## Goals

* Reproduce a real payment reliability failure in a safe lab environment.
* Demonstrate systematic troubleshooting rather than only the finished solution.
* Explore transaction state machines and payment retry semantics.
* Add metrics, logs, dashboards, and integrity alerts.
* Evolve the architecture toward queues and event-driven processing.
* Document both lab decisions and production-grade alternatives.

## Planned Stack

* Debian 13
* Docker Engine
* Docker Compose
* FastAPI
* PostgreSQL
* Prometheus
* Grafana
* Loki
* Nginx
* Cloudflare Tunnel
* Floci
* Optional k3s

## Lab Hardware

The project runs on repurposed hardware:

* HP Pavilion dv6
* Intel Core i7-2630QM
* 8 GB RAM
* 1 TB mechanical HDD
* Debian 13

The limited hardware is intentional: resource constraints are treated as part of the infrastructure design.

## Current Status

### Phase 0 — Environment & Repository Setup

Completed:

* Debian 13 installed headless
* zram and disk swap configured
* Stable network interface configured
* SSH hardened with Ed25519 key-only authentication
* SSH moved to TCP/2222
* Root/password SSH login disabled
* UFW enabled with default-deny inbound policy
* Docker Engine installed
* Docker Compose installed
* Docker access configured for the administrative user
* `docker run hello-world` verified successfully
* Git repository initialized

Next:

* Push the initial repository to GitHub
* Begin Phase 1: implement the normal payment flow

## Planned Architecture — Phase 1

```text
Player
  |
  v
 PAM
  |
  v
 PSP
  |
  v
 Bank
  |
  v
 PSP
  |
  v
 PAM
```

The first version contains no intentional bug. A normal withdrawal must complete exactly once and end in a terminal `success` state.

## Core Reliability Principle

A payment transaction that has already been dispatched to the payment rail must be treated as one-shot.

An ambiguous timeout after dispatch does **not** imply that nothing happened.

Retrying the same transaction ID after that boundary can create duplicate financial effects.

Later phases reproduce that failure and add both prevention and detection.

## Documentation

* `TECHNICAL_HANDOFF.md` — current engineering state
* `JOURNEY.md` — chronological learning and troubleshooting record
* `CONTENT_HANDOFF.md` — potential public-content angles supported by evidence
* `SESSION_HANDOFF_TEMPLATE.md` — repeatable session handoff format

## Project Status

Phase 0: nearly complete
Phase 1: not started
