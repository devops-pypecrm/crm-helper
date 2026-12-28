# Dad-call-recorder — Developer Documentation

**Repo:** `Dad-call-recorder`  
**Stack:** Flutter  
**Credit:** Documentation by **Adithyan Developer, Software Engineer – Prohostix**

---

## ⚠️ Retirement Notice (read first)

`Dad-call-recorder` is **pending retirement — not yet sunset.** `Dad-dialer` is gaining a Play-safe recording path (Tier 0 + a server-number/conference-bridge method — see `Dad-dialer/CALL_RECORDING_SERVER_METHOD_PLAN.md`) intended to replace this app's need to exist.

Retirement is gated on that method reaching **real coverage parity with this app's 5-tier chain** in side-by-side field testing (Phase 4 of the dialer plan — not started yet). Until that validation happens and a retirement date is actually set, this app **keeps shipping/updating as normal**. Do not treat this note as "already deprecated."

---

## 📖 Documentation Index

| Page | What it covers |
|------|----------------|
| [Overview](docs/OVERVIEW.md) | What the app does, 5-tier recording chain, status |
| [Setup Guide](docs/SETUP_GUIDE.md) | Flutter install, run the app |
| [Architecture](docs/ARCHITECTURE.md) | Flutter app structure, recording tiers |
| [Retirement Plan](docs/RETIREMENT.md) | Gate criteria, handoff to Dad-dialer |

---

## 🚀 Quick Start

```bash
git clone git@github-personal:devops-pypecrm/Dad-call-recorder.git
cd Dad-call-recorder
flutter pub get
flutter run
```

This is a standard Flutter app — see `pubspec.yaml` for the Flutter version constraint.

## What It Does

Call recording companion for PypeCRM field sales. Implements a multi-tier recording chain so call audio can be captured on devices where the standard API path is restricted.

## Status

- Actively shipping as normal until retirement gate is met.
- Replacement path lives in `Dad-dialer` (`dad-dialer/playstore-ready` branch).

---
