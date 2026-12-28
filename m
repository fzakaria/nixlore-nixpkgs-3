From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] dotnet: december 2026 releases
Date: Mon, 28 Dec 2026 23:35:37 +0000
Message-ID: <603818.c8167935604@nixpkgs.nixlore.dev>
In-Reply-To: <603818@nixpkgs.nixlore.dev>
References: <603818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603818#issuecomment-8167935604
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603818`
Commit: `2ad80cf06ff805d1d2bd1cd76058c3c92954c7aa`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- clion
- rider

  ❌ 3 packages failed to build:

- python313Packages.clr-loader
- python313Packages.pythonnet
- source2viewer-cli

  ✅ 140 packages built:

- assetripper
- archisteamfarm
- bicep
- apps2samsung
- asn1scc
- crossmacro-daemon
- csharp-ls
- btcpayserver
- cyclonedx-cli
- discordchatexporter-cli
- btcpayserver-altcoins
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dependency-track
- dotnet-ef
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-outdated
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.vmr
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
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_4xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.runtime_10_0-bin
- discordchatexporter-desktop
- azure-functions-core-tools
- empire-compiler
- eddie
- fable
- cleanuparr
- fsautocomplete
- duplicati
- garnet
- galaxy-buds-client
- git-credential-manager
- grooveauthor
- helion
- downkyicore
- interlude
- jackett
- crossmacro
- immichframe
- godot_4_8-mono (godotPackages_4_8.godot-mono)
- legendsviewer-next
- lubelogger
- knossosnet
- n-m3u8dl-re
- naps2
- nbxplorer
- min-ed-launcher
- libation
- officecli
- ersatztv
- netcoredbg
- kavita
- jellyfin
- opentabletdriver
- openutau
- ps3-disc-dumper
- osu-lazer
- omnisharp-roslyn
- prowlarr
- quiver-launcher-unwrapped
- recyclarr
- radarr
- seq-cli
- slsk-batchdl
- slskd
- roslyn-ls
- sockseek
- sonarr
- renode-unstable
- renode
- stelliberty
- technitium-dns-server-library
- sourcegit
- ss14-launcher
- undertalemodcli
- technitium-dns-server
- uvtools
- vintagestory
- uabea
- vrcx
- v2rayn
- wheelwizard
- whisparr (whisparr_2)
- whisparr_3
- novalist
- xivlauncher
- yafc-ce
- zilf
- undercut-f1
- vscode-extensions.ms-azuretools.vscode-bicep
- vrcvideocacher
- quiver-launcher

---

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

source2viewer-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102: Unable to find package System.IO.Hashing with version (&gt;= 11.0.1) [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0 ] [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 0 version(s) in /nix/store/3y7wmjigsa7cqkz863x59r1lpwv0pzfs-dotnet-sdk-11.0.101/share/dotnet/library-packs [/build/source/CLI/CLI.csproj]
/build/source/CLI/CLI.csproj : error NU1102: Unable to find package System.IO.Hashing with version (&gt;= 11.0.1)
/build/source/CLI/CLI.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0 ]
/build/source/CLI/CLI.csproj : error NU1102:   - Found 0 version(s) in /nix/store/3y7wmjigsa7cqkz863x59r1lpwv0pzfs-dotnet-sdk-11.0.101/share/dotnet/library-packs
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102: Unable to find package System.Numerics.Tensors with version (&gt;= 11.0.1) [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0 ] [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 0 version(s) in /nix/store/3y7wmjigsa7cqkz863x59r1lpwv0pzfs-dotnet-sdk-11.0.101/share/dotnet/library-packs [/build/source/CLI/CLI.csproj]
/build/source/CLI/CLI.csproj : error NU1102: Unable to find package System.Numerics.Tensors with version (&gt;= 11.0.1)
/build/source/CLI/CLI.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0 ]
/build/source/CLI/CLI.csproj : error NU1102:   - Found 0 version(s) in /nix/store/3y7wmjigsa7cqkz863x59r1lpwv0pzfs-dotnet-sdk-11.0.101/share/dotnet/library-packs
  Restored /build/source/Misc/SourceGenerators/SourceGenerators.csproj (in 260 ms).
  Failed to restore /build/source/CLI/CLI.csproj (in 224 ms).
  Failed to restore /build/source/ValveResourceFormat/ValveResourceFormat.csproj (in 224 ms).</pre>
