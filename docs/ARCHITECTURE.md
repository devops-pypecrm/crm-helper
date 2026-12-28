# Dad-call-recorder — Architecture

**Repo:** `Dad-call-recorder`  
**Credit:** Documentation by **Adithyan Developer, Software Engineer – Prohostix**

---

## Architecture

Standard Flutter application structure:
- `lib/` — Dart source (screens, providers, services, models)
- `android/` — native Android project (recording permissions, foreground service)
- `pubspec.yaml` — dependencies

Recording is achieved through a multi-tier chain so audio can be captured across device/OS restrictions. Recordings map to `CallRecording` records in `Dad-backend`, tied to a `Lead`.

## Retirement Direction

Replacement recording path is being built in `Dad-dialer` (server-number / conference-bridge method — see `Dad-dialer/CALL_RECORDING_SERVER_METHOD_PLAN.md`). This app is maintained until that path reaches parity.
