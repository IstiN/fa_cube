# fa_cube

fa_cube: declarative command sandboxing for agent harnesses (policy engine + kernel backends: macOS sandbox-exec, Linux unshare, Windows Job Object).

## Contents

- `package:fa_cube/fa_cube.dart` — pure Dart: `CubeSpec` manifests
  (tools / network / fs / env / resources / cache), `CubePolicyEngine`,
  `SandboxedExecutionEnv` / `SandboxedShell` over any `ExecutionEnv`
  (from [`fa_exec_env`](https://github.com/IstiN/fa_exec_env)), the kernel
  backends (macOS `sandbox-exec`, Linux `unshare`, Windows Job Object
  descriptor), the cube registry and network gate.
- `package:fa_cube/io.dart` — `LocalCubeFsProbe`, the `dart:io` symlink probe.
- `schema/cube_schema.json` and [docs/cubes.md](docs/cubes.md) — the manifest
  contract and user guide.

Extracted from
[flutter_agent_harness](https://github.com/IstiN/flutter_agent_harness)
(`lib/src/cube`).

> **Dependency:** `fa_exec_env` is not on pub.dev yet; `pubspec.yaml`
> carries a `dependency_overrides` path entry (`../fa_exec_env`) until the
> owner publishes it.

## Quality gates

Every commit must pass (see `scripts/pre-commit`, CI `quality` job):

1. File size guard — no `.dart` file over 2800 lines
2. `dart format` (blocking)
3. `dart analyze` — zero issues
4. `dart test --coverage` — line coverage of `lib/` ≥ 80%
5. CRAP ratchet — `crap4dart.yaml`, threshold 12.0, only down
6. Duplication guard — jscpd over `lib/` < 1.0%
