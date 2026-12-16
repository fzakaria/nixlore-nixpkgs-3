From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: december 2026 releases
Date: Wed, 16 Dec 2026 02:36:02 +0000
Message-ID: <600349.c7757135160@nixpkgs.nixlore.dev>
In-Reply-To: <600349@nixpkgs.nixlore.dev>
References: <600349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600349#issuecomment-7757135160
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216023602.tg9DFUTwTZvpcP-TlkTCe8Hodo_zRxfj84LTmxcag3Y@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600349`
Commit: `03c7b446e396d5624d5c86f9a476920b05058f25`

---
### `aarch64-darwin`

  ⏩ 17 packages marked as broken and skipped:

- dotnet-aspnetcore_6
- dotnet-aspnetcore_7
- dotnet-runtime_6
- dotnet-runtime_7
- dotnet-sdk_6
- dotnet-sdk_7
- dotnetCorePackages.aspnetcore_6_0-bin
- dotnetCorePackages.aspnetcore_7_0-bin
- dotnetCorePackages.runtime_7_0-bin
- dotnetCorePackages.runtime_6_0-bin
- dotnetCorePackages.sdk_6_0_1xx-bin
- dotnetCorePackages.sdk_6_0-bin
- dotnetCorePackages.sdk_7_0-bin
- dotnetCorePackages.sdk_6_0_4xx-bin
- dotnetCorePackages.sdk_7_0_3xx-bin
- dotnetCorePackages.sdk_7_0_1xx-bin
- dotnetCorePackages.sdk_7_0_4xx-bin

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 15 packages failed to build:

- bicep
- crossmacro
- discordchatexporter-desktop
- openutau
- python313Packages.clr-loader
- python313Packages.pythonnet
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.final-attrs.check-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.final-attrs.override-has-no-effect
- vscode-extensions.ms-azuretools.vscode-bicep

  ✅ 224 packages built:

- apps2samsung
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- asn1scc
- archisteamfarm
- azure-artifacts-credprovider
- avalonia-ilspy
- bililiverecorder
- binary-object-scanner
- bicep-lsp
- blendfarm
- azure-functions-core-tools
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- ciderpress2
- btcpayserver
- btcpayserver-altcoins
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dependency-track
- depotdownloader
- discordchatexporter-cli
- dafny
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_10, dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_8 (dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_10, dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_8 (dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_10, dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_8 (dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.vmr
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_4xx-bin)
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- cleanuparr
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0_1xx-bin
- empire-compiler
- ersatztv
- fable
- famistudio
- fantomas
- downkyicore
- formula
- fracjson
- fsharplint
- garnet
- gh-gei
- fsautocomplete
- git-credential-manager
- duplicati
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- helion
- imewlconverter
- inklecate
- ilspycmd
- jackett
- immichframe
- juniper
- knossosnet
- jellyfin
- liborbispkg-pkgtool
- libation
- luarenamer
- lubelogger
- lumafly
- marksman
- mesen
- lidarr
- mpf-check
- msbuild-structured-log-viewer
- msgraph-cli
- msbuild
- nbxplorer
- n-m3u8dl-re
- obj2tiles
- officecli
- netcoredbg
- omnisharp-roslyn
- patchcil
- pinta
- prowlarr
- ps2patchelf
- puyotools
- jj-pre-push
- recyclarr
- radarr
- rockstarlang
- redumper-gui
- roslyn
- roslyn-ls
- ryubing
- rzls
- seq-cli
- sbom-tool
- skeditor
- slsk-batchdl
- shoko
- sockseek
- smtp4dev
- sonarr
- pre-commit
- ss14-launcher
- sourcegit
- tests.dotnet.cross-target.sdk_8_0
- tests.dotnet.cross-target.sdk_9_0
- steam-lancache-prefill
- spotlight-downloader
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.without-fallback
- torrentstream
- tkmm
- tshock
- upgrade-assistant
- undertalemodcli
- vrcadvert
- tone
- whisparr (whisparr_2)
- wiseunpacker
- yafc-ce
- whisparr_3

---

Error logs: `aarch64-darwin`

bicep
<pre>/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:   &quot;…        │ 0.3s     │…&quot; [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:                ↑ (expected). [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed: Stack Trace: [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.LateBoundTestFramework.Throw(String message) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.TestFrameworkProvider.Throw(String message) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.DefaultAssertionStrategy.HandleFailure(String message) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(String message) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Primitives.StringEqualityStrategy.ValidateAgainstMismatch(IAssertionScope assertion, String subject, String expected) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Primitives.StringValidator.Validate(String subject, String expected) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Primitives.StringAssertions`1.Be(String expected, String because, Object[] becauseArgs) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at Bicep.Cli.UnitTests.Helpers.Deploy.DeploymentRendererTests.Basic_formatting_works() in /nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs:line 75 [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at System.Reflection.MethodBaseInvoker.InterpretedInvoke_Method(Object obj, IntPtr* args) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr) [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:  [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:  [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
  Failed! - Failed: 1, Passed: 73, Skipped: 0, Total: 74, Duration: 824ms - Bicep.Cli.UnitTests.dll (net10.0|arm64)
=/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/bin/Release/net10.0/osx-arm64/Bicep.Cli.UnitTests.dll : error run failed: Tests failed: &#x27;/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/bin/Release/net10.0/osx-arm64/TestResults/Bicep.Cli.UnitTests_net10.0_arm64.log&#x27; [net10.0|arm64] [/nix/var/nix/builds/nix-82007-3147369323/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
</pre>

crossmacro
<pre>=

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=  Determining projects to restore...
/nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.UI.MacOS/CrossMacro.UI.MacOS.csproj : error NU1101: Unable to find package Avalonia.Native. No packages exist with this id in source(s): /nix/store/adqakdd7drcmq4df48lr950ljn9br8vd-dotnet-sdk-10.0.405/share/dotnet/library-packs, _nix
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.Core/CrossMacro.Core.csproj (in 99 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.Platform.MacOS/CrossMacro.Platform.MacOS.csproj (in 99 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.Daemon.Contracts/CrossMacro.Daemon.Contracts.csproj (in 99 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.Platform.Abstractions/CrossMacro.Platform.Abstractions.csproj (in 99 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.Application/CrossMacro.Application.csproj (in 99 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.Infrastructure/CrossMacro.Infrastructure.csproj (in 99 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.Cli/CrossMacro.Cli.csproj (in 99 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.Mcp/CrossMacro.Mcp.csproj (in 14 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.UI/CrossMacro.UI.csproj (in 131 ms).
  Restored /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.UI.Hosting/CrossMacro.UI.Hosting.csproj (in 131 ms).
  Failed to restore /nix/var/nix/builds/nix-82007-3147369783/source/src/CrossMacro.UI.MacOS/CrossMacro.UI.MacOS.csproj (in 133 ms).</pre>

discordchatexporter-desktop
<pre>/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]

Build FAILED.

/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: The &quot;BundleTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-82007-3147369324/nuget.FdhmHY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-82007-3147369324/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:03.11</pre>

openutau
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configureNuget
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configureNuget&quot; }
=========The template &quot;NuGet Config&quot; was created successfully.

Processing post-creation actions...
=

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=  Determining projects to restore...
/nix/var/nix/builds/nix-82007-3147369322/source/OpenUtau.Plugin.Builtin/OpenUtau.Plugin.Builtin.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/adqakdd7drcmq4df48lr950ljn9br8vd-dotnet-sdk-10.0.405/share/dotnet/library-packs, _nix [/nix/var/nix/builds/nix-82007-3147369322/source/OpenUtau/OpenUtau.csproj]
  Failed to restore /nix/var/nix/builds/nix-82007-3147369322/source/OpenUtau.Plugin.Builtin/OpenUtau.Plugin.Builtin.csproj (in 173 ms).
/nix/var/nix/builds/nix-82007-3147369322/source/OpenUtau/OpenUtau.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/adqakdd7drcmq4df48lr950ljn9br8vd-dotnet-sdk-10.0.405/share/dotnet/library-packs, _nix
  Failed to restore /nix/var/nix/builds/nix-82007-3147369322/source/OpenUtau/OpenUtau.csproj (in 106 ms).
/nix/var/nix/builds/nix-82007-3147369322/source/OpenUtau.Core/OpenUtau.Core.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/adqakdd7drcmq4df48lr950ljn9br8vd-dotnet-sdk-10.0.405/share/dotnet/library-packs, _nix [/nix/var/nix/builds/nix-82007-3147369322/source/OpenUtau/OpenUtau.csproj]
  Failed to restore /nix/var/nix/builds/nix-82007-3147369322/source/OpenUtau.Core/OpenUtau.Core.csproj (in 13 ms).</pre>

python313Packages.clr-loader
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/h80j6d5pbs22rqc3ndmlzqsq8ldaf021-clr_loader-0.3.1.tar.gz
source root is clr_loader-0.3.1
setting SOURCE_DATE_EPOCH to timestamp 1776534490 of file &quot;clr_loader-0.3.1/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-clr-loader-0.3.1: ERROR: pattern net8.0\;netstandard2.0 doesn&#x27;t match anything in file &#x27;example/example.csproj&#x27;</pre>
