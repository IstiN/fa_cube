// The shell-flavor capability forwards through SandboxedExecutionEnv exactly
// like BackgroundShell does (gh-2497 in flutter_agent_harness).

import 'package:fa_cube/fa_cube.dart';
import 'package:fa_exec_env/fa_exec_env.dart';
import 'package:fa_exec_env/io.dart';
import 'package:test/test.dart';

void main() {
  setUp(() {
    resetShellFlavorDetection();
    detectShellFlavorProbeOverride = () async => ShellFlavor.dash;
  });

  tearDown(() {
    resetShellFlavorDetection();
    detectShellFlavorProbeOverride = null;
  });

  test('passthrough forwards to the delegate', () async {
    expect(
      await SandboxedExecutionEnv(LocalExecutionEnv(), null).shellFlavor(),
      ShellFlavor.dash,
    );
  });

  test('a non-reporting delegate answers unknown', () async {
    expect(
      await SandboxedExecutionEnv(MemoryExecutionEnv(), null).shellFlavor(),
      ShellFlavor.unknown,
    );
  });
}
