/// fa_cube: declarative sandbox profiles ("cubes") for sandboxed runs.
///
/// A [CubeSpec] manifest (`.fah/cubes/<name>.yaml`) clamps shell commands,
/// filesystem access and network egress for a run. [CubeResolver] locates
/// manifests, [SandboxedExecutionEnv] enforces them over any
/// `ExecutionEnv`, [CubeCacheManager] content-addresses their caches, and
/// `cubeBackendForPlatform` names the OS-level backend.
///
/// Pure Dart — no `dart:io`. The real-filesystem link probe lives behind
/// `package:fa_cube/io.dart`.
library;

export 'src/backends/cube_backend.dart';
export 'src/backends/linux_unshare.dart';
export 'src/backends/macos_sandbox.dart';
export 'src/backends/no_op_backend.dart';
export 'src/backends/windows_job.dart';
export 'src/config/agent_tool_policy.dart';
export 'src/config/cache_policy.dart';
export 'src/config/cube_presets.dart';
export 'src/config/cube_settings.dart';
export 'src/config/cube_spec.dart';
export 'src/config/env_policy.dart';
export 'src/config/fs_policy.dart';
export 'src/config/network_policy.dart';
export 'src/config/resource_limits.dart';
export 'src/config/tool_policy.dart';
export 'src/network_gate.dart';
export 'src/registry/cube_registry.dart';
export 'src/runtime/cache_manager.dart';
export 'src/runtime/cube_fs_guard.dart';
export 'src/runtime/cube_resolver.dart';
export 'src/runtime/policy_engine.dart';
export 'src/runtime/sandboxed_env.dart';
export 'src/runtime/sandboxed_shell.dart';
