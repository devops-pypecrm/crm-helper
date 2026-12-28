# Dad-call-recorder — Overview

**Repo:** `Dad-call-recorder`  
**Credit:** Documentation by **Adithyan Developer, Software Engineer – Prohostix**

---

## Purpose

A Flutter companion app for PypeCRM that records phone calls made by field sales reps and uploads the audio to the CRM backend. It exists because mobile OS sandboxing blocks direct call recording — the app uses a multi-tier chain to capture audio where possible.

## 5-Tier Recording Chain

The app attempts recording through multiple tiers (falling back when a tier isn't available on the device):

1. **Tier 0** — standard API recording path
2. **Tier 1–4** — alternative capture methods (accessibility service, conference bridge, server-mediated recording, etc.)

Exact tier implementation details are in the Flutter source under `lib/`.

## Integration

- Recordings are associated with a `Lead` in `Dad-backend` (the `CallRecording` model).
- The Android WebView wrapper in `Dad-frontend` (`com.pypecrm.app`) also exposes call-recording bridge capabilities.

## Status

Pending retirement once `Dad-dialer` reaches recording-parity in field testing. Until then, maintained and shipping normally.
