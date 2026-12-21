From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_11.vmr: fix link order of libunwind
Date: Mon, 21 Dec 2026 18:15:57 +0000
Message-ID: <605558.c7922069045@nixpkgs.nixlore.dev>
In-Reply-To: <605558@nixpkgs.nixlore.dev>
References: <605558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605558#issuecomment-7922069045
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605558 --tests`
Commit: `0f709a579b56201b0bb54007e807a2e5ade93b36`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- source2viewer-cli

  ✅ 78 tests built:

- dotnet-aspnetcore_11.tests.version (dotnetCorePackages.aspnetcore_11_0.tests.version, dotnetCorePackages.dotnet_11.aspnetcore.tests.version)
- dotnet-runtime_11.tests.version (dotnetCorePackages.dotnet_11.runtime.tests.version, dotnetCorePackages.runtime_11_0.tests.version)
- dotnet-sdk_11.tests.buildDotnetModule.cross-target.sdk_10_0 (dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.cross-target.sdk_10_0, dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.cross-target.sdk_10_0, dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.cross-target.sdk_10_0, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.cross-target.sdk_10_0)
- dotnet-sdk_11.tests.buildDotnetModule.cross-target.sdk_8_0 (dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.cross-target.sdk_8_0, dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.cross-target.sdk_8_0, dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.cross-target.sdk_8_0, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.cross-target.sdk_8_0)
- dotnet-sdk_11.tests.buildDotnetModule.cross-target.sdk_9_0 (dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.cross-target.sdk_9_0, dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.cross-target.sdk_9_0, dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.cross-target.sdk_9_0, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.cross-target.sdk_9_0)
- dotnet-sdk_11.tests.buildDotnetModule.final-attrs.check-output (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.final-attrs.check-output, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.final-attrs.check-output)
- dotnet-sdk_11.tests.buildDotnetModule.final-attrs.output-matches-const (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.final-attrs.output-matches-const, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.final-attrs.output-matches-const)
- dotnet-sdk_11.tests.buildDotnetModule.final-attrs.override-has-no-effect (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.final-attrs.override-has-no-effect, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.final-attrs.override-has-no-effect)
- dotnet-sdk_11.tests.buildDotnetModule.final-attrs.override-modifies-output (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.final-attrs.override-modifies-output, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.final-attrs.override-modifies-output)
- dotnet-sdk_11.tests.buildDotnetModule.nuget-deps.derivation (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.nuget-deps.derivation, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.nuget-deps.derivation)
- dotnet-sdk_11.tests.buildDotnetModule.nuget-deps.json-file (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.nuget-deps.json-file, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.nuget-deps.json-file)
- dotnet-sdk_11.tests.buildDotnetModule.nuget-deps.list (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.nuget-deps.list, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.nuget-deps.list)
- dotnet-sdk_11.tests.buildDotnetModule.nuget-deps.nix-file (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.nuget-deps.nix-file, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.nuget-deps.nix-file)
- dotnet-sdk_11.tests.buildDotnetModule.nuget-deps.null (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.nuget-deps.null, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.nuget-deps.null)
- dotnet-sdk_11.tests.buildDotnetModule.project-references (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.project-references, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.project-references)
- dotnet-sdk_11.tests.buildDotnetModule.structured-attrs.check-output (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.structured-attrs.check-output, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.structured-attrs.check-output)
- dotnet-sdk_11.tests.buildDotnetModule.structured-attrs.no-structured-attrs (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.structured-attrs.no-structured-attrs, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.structured-attrs.no-structured-attrs)
- dotnet-sdk_11.tests.buildDotnetModule.use-dotnet-from-env.fallback (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.use-dotnet-from-env.fallback, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.use-dotnet-from-env.fallback)
- dotnet-sdk_11.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-path-env (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-path-env, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-path-env)
- dotnet-sdk_11.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-root-env (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-root-env, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-root-env)
- dotnet-sdk_11.tests.buildDotnetModule.use-dotnet-from-env.without-fallback (dotnetCorePackages.sdk_11_0.tests.buildDotnetModule.use-dotnet-from-env.without-fallback, dotnetCorePackages.sdk_11_0_1xx.tests.buildDotnetModule.use-dotnet-from-env.without-fallback)
- dotnet-sdk_11.tests.console.cs.aot (dotnetCorePackages.sdk_11_0.tests.console.cs.aot, dotnetCorePackages.sdk_11_0_1xx.tests.console.cs.aot)
- dotnet-sdk_11.tests.console.cs.publish (dotnetCorePackages.dotnet_11.sdk.tests.console.cs.publish, dotnetCorePackages.sdk_11_0-source.tests.console.cs.publish, dotnetCorePackages.sdk_11_0.tests.console.cs.publish, dotnetCorePackages.sdk_11_0_1xx.tests.console.cs.publish)
- dotnet-sdk_11.tests.console.cs.ready-to-run (dotnetCorePackages.sdk_11_0.tests.console.cs.ready-to-run, dotnetCorePackages.sdk_11_0_1xx.tests.console.cs.ready-to-run)
- dotnet-sdk_11.tests.console.cs.run (dotnetCorePackages.dotnet_11.sdk.tests.console.cs.run, dotnetCorePackages.sdk_11_0-source.tests.console.cs.run, dotnetCorePackages.sdk_11_0.tests.console.cs.run, dotnetCorePackages.sdk_11_0_1xx.tests.console.cs.run)
- dotnet-sdk_11.tests.console.cs.self-contained (dotnetCorePackages.sdk_11_0.tests.console.cs.self-contained, dotnetCorePackages.sdk_11_0_1xx.tests.console.cs.self-contained)
- dotnet-sdk_11.tests.console.cs.single-file (dotnetCorePackages.sdk_11_0.tests.console.cs.single-file, dotnetCorePackages.sdk_11_0_1xx.tests.console.cs.single-file)
- dotnet-sdk_11.tests.console.fs.aot (dotnetCorePackages.sdk_11_0.tests.console.fs.aot, dotnetCorePackages.sdk_11_0_1xx.tests.console.fs.aot)
- dotnet-sdk_11.tests.console.fs.publish (dotnetCorePackages.dotnet_11.sdk.tests.console.fs.publish, dotnetCorePackages.sdk_11_0-source.tests.console.fs.publish, dotnetCorePackages.sdk_11_0.tests.console.fs.publish, dotnetCorePackages.sdk_11_0_1xx.tests.console.fs.publish)
- dotnet-sdk_11.tests.console.fs.ready-to-run (dotnetCorePackages.sdk_11_0.tests.console.fs.ready-to-run, dotnetCorePackages.sdk_11_0_1xx.tests.console.fs.ready-to-run)
- dotnet-sdk_11.tests.console.fs.run (dotnetCorePackages.dotnet_11.sdk.tests.console.fs.run, dotnetCorePackages.sdk_11_0-source.tests.console.fs.run, dotnetCorePackages.sdk_11_0.tests.console.fs.run, dotnetCorePackages.sdk_11_0_1xx.tests.console.fs.run)
- dotnet-sdk_11.tests.console.fs.self-contained (dotnetCorePackages.sdk_11_0.tests.console.fs.self-contained, dotnetCorePackages.sdk_11_0_1xx.tests.console.fs.self-contained)
- dotnet-sdk_11.tests.console.fs.single-file (dotnetCorePackages.sdk_11_0.tests.console.fs.single-file, dotnetCorePackages.sdk_11_0_1xx.tests.console.fs.single-file)
- dotnet-sdk_11.tests.console.vb.aot (dotnetCorePackages.sdk_11_0.tests.console.vb.aot, dotnetCorePackages.sdk_11_0_1xx.tests.console.vb.aot)
- dotnet-sdk_11.tests.console.vb.publish (dotnetCorePackages.dotnet_11.sdk.tests.console.vb.publish, dotnetCorePackages.sdk_11_0-source.tests.console.vb.publish, dotnetCorePackages.sdk_11_0.tests.console.vb.publish, dotnetCorePackages.sdk_11_0_1xx.tests.console.vb.publish)
- dotnet-sdk_11.tests.console.vb.ready-to-run (dotnetCorePackages.sdk_11_0.tests.console.vb.ready-to-run, dotnetCorePackages.sdk_11_0_1xx.tests.console.vb.ready-to-run)
- dotnet-sdk_11.tests.console.vb.run (dotnetCorePackages.dotnet_11.sdk.tests.console.vb.run, dotnetCorePackages.sdk_11_0-source.tests.console.vb.run, dotnetCorePackages.sdk_11_0.tests.console.vb.run, dotnetCorePackages.sdk_11_0_1xx.tests.console.vb.run)
- dotnet-sdk_11.tests.console.vb.self-contained (dotnetCorePackages.sdk_11_0.tests.console.vb.self-contained, dotnetCorePackages.sdk_11_0_1xx.tests.console.vb.self-contained)
- dotnet-sdk_11.tests.console.vb.single-file (dotnetCorePackages.sdk_11_0.tests.console.vb.single-file, dotnetCorePackages.sdk_11_0_1xx.tests.console.vb.single-file)
- dotnet-sdk_11.tests.version (dotnetCorePackages.dotnet_11.sdk.tests.version, dotnetCorePackages.sdk_11_0-source.tests.version, dotnetCorePackages.sdk_11_0.tests.version, dotnetCorePackages.sdk_11_0_1xx.tests.version)
- dotnet-sdk_11.tests.web.cs (dotnetCorePackages.dotnet_11.sdk.tests.web.cs, dotnetCorePackages.sdk_11_0-source.tests.web.cs, dotnetCorePackages.sdk_11_0.tests.web.cs, dotnetCorePackages.sdk_11_0_1xx.tests.web.cs)
- dotnet-sdk_11.tests.web.fs (dotnetCorePackages.dotnet_11.sdk.tests.web.fs, dotnetCorePackages.sdk_11_0-source.tests.web.fs, dotnetCorePackages.sdk_11_0.tests.web.fs, dotnetCorePackages.sdk_11_0_1xx.tests.web.fs)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.final-attrs.check-output (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.final-attrs.check-output)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.final-attrs.output-matches-const (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.final-attrs.output-matches-const)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.final-attrs.override-has-no-effect (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.final-attrs.override-has-no-effect)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.final-attrs.override-modifies-output (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.final-attrs.override-modifies-output)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.nuget-deps.derivation (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.nuget-deps.derivation)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.nuget-deps.json-file (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.nuget-deps.json-file)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.nuget-deps.list (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.nuget-deps.list)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.nuget-deps.nix-file (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.nuget-deps.nix-file)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.nuget-deps.null (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.nuget-deps.null)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.project-references (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.project-references)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.structured-attrs.check-output (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.structured-attrs.check-output)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.structured-attrs.no-structured-attrs (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.structured-attrs.no-structured-attrs)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.use-dotnet-from-env.fallback (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.use-dotnet-from-env.fallback)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-path-env (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-path-env)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-root-env (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.use-dotnet-from-env.use-dotnet-root-env)
- dotnetCorePackages.dotnet_11.sdk.tests.buildDotnetModule.use-dotnet-from-env.without-fallback (dotnetCorePackages.sdk_11_0-source.tests.buildDotnetModule.use-dotnet-from-env.without-fallback)
- dotnetCorePackages.dotnet_11.sdk.tests.console.cs.aot (dotnetCorePackages.sdk_11_0-source.tests.console.cs.aot)
- dotnetCorePackages.dotnet_11.sdk.tests.console.cs.ready-to-run (dotnetCorePackages.sdk_11_0-source.tests.console.cs.ready-to-run)
- dotnetCorePackages.dotnet_11.sdk.tests.console.cs.self-contained (dotnetCorePackages.sdk_11_0-source.tests.console.cs.self-contained)
- dotnetCorePackages.dotnet_11.sdk.tests.console.cs.single-file (dotnetCorePackages.sdk_11_0-source.tests.console.cs.single-file)
- dotnetCorePackages.dotnet_11.sdk.tests.console.fs.aot (dotnetCorePackages.sdk_11_0-source.tests.console.fs.aot)
- dotnetCorePackages.dotnet_11.sdk.tests.console.fs.ready-to-run (dotnetCorePackages.sdk_11_0-source.tests.console.fs.ready-to-run)
- dotnetCorePackages.dotnet_11.sdk.tests.console.fs.self-contained (dotnetCorePackages.sdk_11_0-source.tests.console.fs.self-contained)
- dotnetCorePackages.dotnet_11.sdk.tests.console.fs.single-file (dotnetCorePackages.sdk_11_0-source.tests.console.fs.single-file)
- dotnetCorePackages.dotnet_11.sdk.tests.console.vb.aot (dotnetCorePackages.sdk_11_0-source.tests.console.vb.aot)
- dotnetCorePackages.dotnet_11.sdk.tests.console.vb.ready-to-run (dotnetCorePackages.sdk_11_0-source.tests.console.vb.ready-to-run)
- dotnetCorePackages.dotnet_11.sdk.tests.console.vb.self-contained (dotnetCorePackages.sdk_11_0-source.tests.console.vb.self-contained)
- dotnetCorePackages.dotnet_11.sdk.tests.console.vb.single-file (dotnetCorePackages.sdk_11_0-source.tests.console.vb.single-file)
- roslyn-ls.tests.no-sdk
- roslyn-ls.tests.thin-client
- roslyn-ls.tests.thin-client-daemon
- roslyn-ls.tests.version
- roslyn-ls.tests.with-net10-sdk
- roslyn-ls.tests.with-net11-sdk
- roslyn-ls.tests.with-net8-sdk
- roslyn-ls.tests.with-net9-sdk

  ✅ 26 packages built:

- archisteamfarm
- csharp-ls
- csharpier
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
- fracjson
- ilspycmd
- ps3-disc-dumper
- roslyn-ls
- skeditor
- stelliberty
- tone

---

source2viewer-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102: Unable to find package System.IO.Hashing with version (&gt;= 11.0.1) [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0 ] [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 0 version(s) in /nix/store/9ycmycbpn09j9fs6wbr23b23yvlqs1q2-dotnet-sdk-11.0.101/share/dotnet/library-packs [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102: Unable to find package System.Numerics.Tensors with version (&gt;= 11.0.1) [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0 ] [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 0 version(s) in /nix/store/9ycmycbpn09j9fs6wbr23b23yvlqs1q2-dotnet-sdk-11.0.101/share/dotnet/library-packs [/build/source/CLI/CLI.csproj]
/build/source/CLI/CLI.csproj : error NU1102: Unable to find package System.IO.Hashing with version (&gt;= 11.0.1)
/build/source/CLI/CLI.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0 ]
/build/source/CLI/CLI.csproj : error NU1102:   - Found 0 version(s) in /nix/store/9ycmycbpn09j9fs6wbr23b23yvlqs1q2-dotnet-sdk-11.0.101/share/dotnet/library-packs
/build/source/CLI/CLI.csproj : error NU1102: Unable to find package System.Numerics.Tensors with version (&gt;= 11.0.1)
/build/source/CLI/CLI.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0 ]
/build/source/CLI/CLI.csproj : error NU1102:   - Found 0 version(s) in /nix/store/9ycmycbpn09j9fs6wbr23b23yvlqs1q2-dotnet-sdk-11.0.101/share/dotnet/library-packs
  Restored /build/source/Misc/SourceGenerators/SourceGenerators.csproj (in 281 ms).
  Failed to restore /build/source/ValveResourceFormat/ValveResourceFormat.csproj (in 281 ms).
  Failed to restore /build/source/CLI/CLI.csproj (in 281 ms).</pre>
