From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Thu, 24 Dec 2026 18:33:17 +0000
Message-ID: <603906.c8042708170@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#issuecomment-8042708170
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603906`
Commit: `091fc449e831eb557052fd9aa9d9b19f3312a419`

---
### `aarch64-darwin`

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 12 packages failed to build:

- bicep
- bicep-lsp
- crossmacro
- discordchatexporter-desktop
- downkyicore
- ilspycmd
- openutau
- python313Packages.clr-loader
- python313Packages.pythonnet
- radarr
- sonarr
- vscode-extensions.ms-azuretools.vscode-bicep

  ✅ 213 packages built:

- apps2samsung
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- asn1scc
- archisteamfarm
- azure-artifacts-credprovider
- blendfarm
- binary-object-scanner
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- azure-functions-core-tools
- ciderpress2
- btcpayserver
- clps2c-compiler
- btcpayserver-altcoins
- csharp-ls
- csharprepl
- cyclonedx-cli
- csharpier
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
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- empire-compiler
- cleanuparr
- ersatztv
- fable
- famistudio
- fantomas
- formula
- fracjson
- evelens
- fsharplint
- garnet
- gh-gei
- duplicati
- fsautocomplete
- git-credential-manager
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4_7.godot-mono, godotPackages_4.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- godot_4_8-mono (godotPackages_4_8.godot-mono)
- helion
- imewlconverter
- inklecate
- immichframe
- jackett
- juniper
- knossosnet
- jellyfin
- liborbispkg-pkgtool
- libation
- luarenamer
- lubelogger
- lumafly
- lidarr
- marksman
- mpf-check
- mesen
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- narchive
- msbuild
- nbxplorer
- obj2tiles
- officecli
- netcoredbg
- omnisharp-roslyn
- patchcil
- pinta
- jj-pre-push
- ps2patchelf
- puyotools
- prowlarr
- recyclarr
- redumper-gui
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- seq-cli
- sbom-tool
- skeditor
- slsk-batchdl
- pre-commit
- shoko
- sockseek
- sourcegit
- smtp4dev
- steam-lancache-prefill
- ss14-launcher
- tests.dotnet.cross-target.sdk_8_0
- tests.dotnet.cross-target.sdk_9_0
- spotlight-downloader
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- torrentstream
- tkmm
- undertalemodcli
- upgrade-assistant
- tshock
- vrcadvert
- whisparr (whisparr_2)
- tone
- wiseunpacker
- yafc-ce
- whisparr_3

---

Error logs: `aarch64-darwin`

bicep
<pre>Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
dyld[27453] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Referenced from : error : &lt;CC9A6E65-3A1E-32B0-A771-538363FEE3F5&gt; /nix/store/w83zb12rb0favngww63gb8l8mfbnrfnl-Grpc.Tools-2.83.0/share/nuget/packages/grpc.tools/2.83.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Bicep.IO -&gt; /nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.IO/bin/Release/net10.0/osx-arm64/Azure.Bicep.IO.dll
  Bicep.Core -&gt; /nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.Core/bin/Release/net10.0/osx-arm64/Azure.Bicep.Core.dll
  Bicep.Decompiler -&gt; /nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.Decompiler/bin/Release/net10.0/osx-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

dyld[27453] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Referenced from : error : &lt;CC9A6E65-3A1E-32B0-A771-538363FEE3F5&gt; /nix/store/w83zb12rb0favngww63gb8l8mfbnrfnl-Grpc.Tools-2.83.0/share/nuget/packages/grpc.tools/2.83.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-58543-1612004273/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:17.85</pre>

bicep-lsp
<pre>  Bicep.Core -&gt; /nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Core/bin/Release/net8.0/osx-arm64/Azure.Bicep.Core.dll
/nix/var/nix/builds/nix-58543-1611943689/nuget.qIfaaa/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-58543-1611943689/nuget.qIfaaa/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
  Bicep.Decompiler -&gt; /nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Decompiler/bin/Release/net8.0/osx-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

/nix/var/nix/builds/nix-58543-1611943689/nuget.qIfaaa/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.IO&#x27;. [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-58543-1611943689/nuget.qIfaaa/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-58543-1611943689/nuget.qIfaaa/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Core&#x27;. [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-58543-1611943689/nuget.qIfaaa/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-58543-1611943689/nuget.qIfaaa/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-58543-1611943689/nuget.qIfaaa/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
dyld[71204] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Referenced from : error : &lt;0F11E6CA-E6FF-37EA-BB15-B01B2A7213FE&gt; /nix/store/nm7s1vmbjw14bg7w531112ji6p015n29-Grpc.Tools-2.69.0/share/nuget/packages/grpc.tools/2.69.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-58543-1611943689/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
    6 Warning(s)
    3 Error(s)

Time Elapsed 00:00:11.16</pre>

crossmacro
<pre>

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.Platform.Abstractions/CrossMacro.Platform.Abstractions.csproj (in 184 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.Mcp/CrossMacro.Mcp.csproj (in 185 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.Daemon.Contracts/CrossMacro.Daemon.Contracts.csproj (in 177 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.UI.Hosting/CrossMacro.UI.Hosting.csproj (in 190 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.Core/CrossMacro.Core.csproj (in 174 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.Cli/CrossMacro.Cli.csproj (in 174 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.Application/CrossMacro.Application.csproj (in 174 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.Infrastructure/CrossMacro.Infrastructure.csproj (in 174 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.Platform.MacOS/CrossMacro.Platform.MacOS.csproj (in 174 ms).
  Restored /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.UI/CrossMacro.UI.csproj (in 191 ms).
/nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.UI.MacOS/CrossMacro.UI.MacOS.csproj : error NU1101: Unable to find package Avalonia.Native. No packages exist with this id in source(s): /nix/store/h6c7svxjarm9q5xnkwn59bz4wnlp65yf-dotnet-sdk-10.0.405/share/dotnet/library-packs, _nix
  Failed to restore /nix/var/nix/builds/nix-58543-1612010132/source/src/CrossMacro.UI.MacOS/CrossMacro.UI.MacOS.csproj (in 20 ms).</pre>

discordchatexporter-desktop
<pre>/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]

Build FAILED.

/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: The &quot;BundleTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-58543-1612011878/nuget.NprKce/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-58543-1612011878/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:06.50</pre>

downkyicore
<pre>  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-58543-1612008606/source/DownKyi.Core/DownKyi.Core.csproj (in 183 ms).
  Restored /nix/var/nix/builds/nix-58543-1612008606/source/DownKyi/DownKyi.csproj (in 185 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
dyld[94799] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-58543-1612008606/source/DownKyi.Core/DownKyi.Core.csproj]
  Referenced from : error : &lt;EE6F0047-CEB9-3B44-BA91-DB7136E57E86&gt; /nix/store/cflvrg8mizkan5aijjfkl7xcnaq8f2kd-Grpc.Tools-2.82.0/share/nuget/packages/grpc.tools/2.82.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-58543-1612008606/source/DownKyi.Core/DownKyi.Core.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-58543-1612008606/source/DownKyi.Core/DownKyi.Core.csproj]

Build FAILED.

dyld[94799] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-58543-1612008606/source/DownKyi.Core/DownKyi.Core.csproj]
  Referenced from : error : &lt;EE6F0047-CEB9-3B44-BA91-DB7136E57E86&gt; /nix/store/cflvrg8mizkan5aijjfkl7xcnaq8f2kd-Grpc.Tools-2.82.0/share/nuget/packages/grpc.tools/2.82.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-58543-1612008606/source/DownKyi.Core/DownKyi.Core.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-58543-1612008606/source/DownKyi.Core/DownKyi.Core.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:01.03</pre>

ilspycmd
<pre>  Restored /nix/var/nix/builds/nix-58543-1612020071/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj (in 48 ms).
  Restored /nix/var/nix/builds/nix-58543-1612020071/source/ICSharpCode.ILSpyCmd.Tests/ICSharpCode.ILSpyCmd.Tests.csproj (in 120 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
  /nix/var/nix/builds/nix-58543-1612020071/MSBuildTemp1o9GLZ/tmp1444349e3ad14f82902f7db2f05a3950.exec.cmd: line 2: git: command not found
/nix/var/nix/builds/nix-58543-1612020071/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj(166,5): warning MSB3073: The command &quot;git rev-parse HEAD^{commit}&quot; exited with code 127.
/nix/var/nix/builds/nix-58543-1612020071/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj(169,5): error : Could not load ICU data. UErrorCode: 2
/nix/var/nix/builds/nix-58543-1612020071/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj(169,5): error MSB3073: The command &quot;pwsh -NoProfile -ExecutionPolicy Bypass -File BuildTools/update-assemblyinfo.ps1 Release&quot; exited with code 134.

Build FAILED.

/nix/var/nix/builds/nix-58543-1612020071/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj(166,5): warning MSB3073: The command &quot;git rev-parse HEAD^{commit}&quot; exited with code 127.
/nix/var/nix/builds/nix-58543-1612020071/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj(169,5): error : Could not load ICU data. UErrorCode: 2
/nix/var/nix/builds/nix-58543-1612020071/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj(169,5): error MSB3073: The command &quot;pwsh -NoProfile -ExecutionPolicy Bypass -File BuildTools/update-assemblyinfo.ps1 Release&quot; exited with code 134.
    1 Warning(s)
    2 Error(s)

Time Elapsed 00:00:01.23</pre>

openutau
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configureNuget
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configureNuget&quot; }
The template &quot;NuGet Config&quot; was created successfully.

Processing post-creation actions...

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
/nix/var/nix/builds/nix-58543-1612018582/source/OpenUtau.Core/OpenUtau.Core.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/h6c7svxjarm9q5xnkwn59bz4wnlp65yf-dotnet-sdk-10.0.405/share/dotnet/library-packs, _nix [/nix/var/nix/builds/nix-58543-1612018582/source/OpenUtau/OpenUtau.csproj]
  Failed to restore /nix/var/nix/builds/nix-58543-1612018582/source/OpenUtau.Core/OpenUtau.Core.csproj (in 213 ms).
/nix/var/nix/builds/nix-58543-1612018582/source/OpenUtau/OpenUtau.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/h6c7svxjarm9q5xnkwn59bz4wnlp65yf-dotnet-sdk-10.0.405/share/dotnet/library-packs, _nix
  Failed to restore /nix/var/nix/builds/nix-58543-1612018582/source/OpenUtau/OpenUtau.csproj (in 113 ms).
/nix/var/nix/builds/nix-58543-1612018582/source/OpenUtau.Plugin.Builtin/OpenUtau.Plugin.Builtin.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/h6c7svxjarm9q5xnkwn59bz4wnlp65yf-dotnet-sdk-10.0.405/share/dotnet/library-packs, _nix [/nix/var/nix/builds/nix-58543-1612018582/source/OpenUtau/OpenUtau.csproj]
  Failed to restore /nix/var/nix/builds/nix-58543-1612018582/source/OpenUtau.Plugin.Builtin/OpenUtau.Plugin.Builtin.csproj (in 12 ms).</pre>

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

radarr
<pre>
  Standard Output Messages:
 16:19:27.6 Info: --- Start: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate ---
 16:19:27.6 Debug: Invalid SSL certificate file or password. No error. Interop+AppleCrypto+AppleCommonCryptoCryptographicException: No error.
    at System.Security.Cryptography.X509Certificates.SecTrustChainPal.Execute(DateTime verificationTime, Boolean allowNetwork, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationFlag revocationFlag)
    at System.Security.Cryptography.X509Certificates.ChainPal.BuildChain(Boolean useMachineContext, ICertificatePal cert, X509Certificate2Collection extraStore, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationMode revocationMode, X509RevocationFlag revocationFlag, X509Certificate2Collection customTrustStore, X509ChainTrustMode trustMode, DateTime verificationTime, TimeSpan timeout, Boolean disableAia)
    at System.Security.Cryptography.X509Certificates.X509Chain.Build(X509Certificate2 certificate, Boolean throwOnException)
    at System.Net.Security.SslStreamCertificateContext.Create(X509Certificate2 target, X509Certificate2Collection additionalCertificates, Boolean offline, SslCertificateTrust trust, Boolean noOcspFetch)
    at NzbDrone.Common.Http.SslCertificateLoader.LoadCertificateContext(String certPath, String keyPath, String certPassword) in ./NzbDrone.Common/Http/SslCertificateLoader.cs:line 48
    at Radarr.Http.Validation.CertificateValidator.IsValid(PropertyValidatorContext context) in ./Radarr.Http/Validation/CertificateValidator.cs:line 30
 16:19:27.6 Info: --- End: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate ---

Test Run Failed.
Total tests: 30
     Passed: 28
     Failed: 2
 Total time: 1.1872 Seconds
VSTEST_ARTIFACTS_DIRECTORY environment variable was not found, falling back to a user-private temporary directory. This is most likely caused by an outdated Microsoft.NET.Test.Sdk package reference in the test project.</pre>

sonarr
<pre>16:28:41.4 Info: --- Start: NzbDrone.Api.Test.v5.Episodes.EpisodeControllerFixture.should_return_episodes_without_file_when_episode_file_was_deleted ---
16:28:41.4 Info: --- End: NzbDrone.Api.Test.v5.Episodes.EpisodeControllerFixture.should_return_episodes_without_file_when_episode_file_was_deleted ---

  Passed should_return_first_season_as_season_number [5 ms]
  Passed should_return_negative_season_number_when_there_are_no_seasons [&lt; 1 ms]
  Passed should_deserialize_releaseprofile_v3_ignored_null [16 ms]
  Passed should_deserialize_releaseprofile_v3_ignored_string [5 ms]
  Passed should_deserialize_releaseprofile_v3_ignored_string_array [&lt; 1 ms]
  Passed should_throw_with_bad_releaseprofile_v3_ignored_type [3 ms]
  Passed should_return_episode_without_file_when_episode_file_was_deleted [19 ms]
  Passed should_return_episodes_without_file_when_episode_file_was_deleted [4 ms]
  Passed should_group_episodes_by_season [11 ms]
  Passed should_return_empty_seasons_when_queue_item_has_no_episodes [1 ms]

Test Run Failed.
Total tests: 40
     Passed: 38
     Failed: 2
 Total time: 1.1645 Seconds
VSTEST_ARTIFACTS_DIRECTORY environment variable was not found, falling back to a user-private temporary directory. This is most likely caused by an outdated Microsoft.NET.Test.Sdk package reference in the test project.</pre>
