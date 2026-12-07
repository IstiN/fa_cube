# Changelog

## Unreleased

- Scaffold: quality-gate chain (size/format/analyze/coverage/CRAP/jscpd)
  identical to flutter_agent_harness.
- Extracted the cube module from flutter_agent_harness (`lib/src/cube`):
  config/policy engine, sandboxed env/shell, kernel backends, registry,
  network gate, `schema/cube_schema.json`, `docs/cubes.md` and the unit
  suite. `LocalCubeFsProbe` now lives in `lib/io.dart`.
- Synced with flutter_agent_harness `origin/main` (cb1c94b170): fs-policy /
  fs-guard / sandboxed env+shell / macOS profile updates; shell-flavor
  forwarding test.
