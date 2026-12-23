From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Wed, 23 Dec 2026 21:13:15 +0000
Message-ID: <603906.c8009048937@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#issuecomment-8009048937
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603906`
Commit: `091fc449e831eb557052fd9aa9d9b19f3312a419`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- clion
- rider

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 3 packages failed to build:

- python313Packages.clr-loader
- python313Packages.pythonnet
- source2viewer-cli

  ✅ 297 packages built:

- arcdps-log-manager
- archisteamfarm
- audiothekar
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avdump3
- asn1scc
- assetripper
- azure-artifacts-credprovider
- alttpr-opentracker
- apps2samsung
- binary-object-scanner
- bicep
- bms-to-osu
- am2rlauncher
- bs-manager
- blendfarm
- celeste64
- certdump
- ciderpress2
- bicep-lsp
- clps2c-compiler
- crossmacro
- crossmacro-daemon
- cleanuparr
- csharp-ls
- csharpier
- csharprepl
- boogie (dotnetPackages.Boogie)
- crosspatch
- cyclonedx-cli
- dependency-track
- btcpayserver-altcoins
- depotdownloader
- discordchatexporter-cli
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_10, dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_8 (dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- btcpayserver
- dotnet-outdated
- azure-functions-core-tools
- dotnet-runtime (dotnet-runtime_10, dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_8 (dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_10, dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_8 (dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnet-repl
- dotnetCorePackages.dotnet_10.aspnetcore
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
- dotnetCorePackages.dotnet_10.runtime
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
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnet-ef
- denaro
- downkyicore
- avalonia
- discordchatexporter-desktop
- dafny
- empire-compiler
- fable
- everest
- fantomas
- famistudio
- formula
- evelens
- fsharplint
- fracjson
- ersatztv
- eventstore
- garnet
- gh-gei
- duplicati
- git-credential-manager
- galaxy-buds-client
- fsautocomplete
- godot3-mono
- github-runner
- godot3-mono-debug-server
- godot3-mono-server
- godot3-mono-export-templates
- eddie
- godot-mono (godotPackages.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot3-mono-headless
- godot_4_8-mono (godotPackages_4_8.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- grooveauthor
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- inklecate
- imewlconverter
- immichframe
- ilspycmd
- helion
- juniper
- hedgemodmanager
- interlude
- kryptor
- grayjay
- knossosnet
- liborbispkg-pkgtool
- legendsviewer-next
- luarenamer
- lubelogger
- jj-pre-push
- lumafly
- jellyfin
- marksman
- melonloader-installer
- mpf-check
- libation
- mesen
- min-ed-launcher
- msbuild
- n-m3u8dl-re
- mqttmultimeter
- jackett
- msbuild-structured-log-viewer
- lidarr
- narchive
- nbxplorer
- obj2tiles
- officecli
- netcoredbg
- msgraph-cli
- olympus-unwrapped
- olympus
- opentabletdriver
- kavita
- networkminer
- pablodraw
- patchcil
- novalist
- naps2
- pinta
- pbm
- openra
- osu-lazer
- ps3-disc-dumper
- ps2patchelf
- openutau
- puyotools
- pre-commit
- omnisharp-roslyn
- readarr
- redumper-gui
- recyclarr
- prowlarr
- radarr
- qbittorrent-cli
- retrospy
- renode
- rockstarlang
- roslyn
- renode-unstable
- renode-unstable-bin
- pixieditor
- roslyn-ls
- rhythia
- renode-bin
- seq-cli
- skeditor
- pupdate
- slsk-batchdl
- slskd
- sbom-tool
- sockseek
- scarab
- sonarr
- spotlight-downloader
- steam-lancache-prefill
- sourcegit
- ryubing
- stelliberty
- technitium-dns-server-library
- technitium-dns-server
- tests.dotnet.cross-target.sdk_9_0
- shoko
- tests.dotnet.cross-target.sdk_8_0
- tagger
- tests.dotnet.final-attrs.check-output
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- rzls
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.final-attrs.override-modifies-output
- tone
- tests.dotnet.final-attrs.override-has-no-effect
- tt-smi
- ss14-launcher
- ultimate-doom-builder
- smtp4dev
- torrentstream
- upgrade-assistant
- undertalemodcli
- v2rayn
- vintagestory
- vrcadvert
- uabea
- uvtools
- vrcx
- tt-system-tools
- tshock
- undercut-f1
- windmill
- wiseunpacker
- whisparr (whisparr_2)
- yafc-ce
- zilf
- yarnspinner-console
- whisparr_3
- tkmm
- vscode-extensions.ms-azuretools.vscode-bicep
- xivlauncher
- vrcvideocacher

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
/build/source/CLI/CLI.csproj : error NU1102: Unable to find package System.IO.Hashing with version (&gt;= 11.0.1)
/build/source/CLI/CLI.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0 ]
/build/source/CLI/CLI.csproj : error NU1102:   - Found 0 version(s) in /nix/store/i2h405xxykpm95l1qwklq19cjjpvhgl2-dotnet-sdk-11.0.101/share/dotnet/library-packs
/build/source/CLI/CLI.csproj : error NU1102: Unable to find package System.Numerics.Tensors with version (&gt;= 11.0.1)
/build/source/CLI/CLI.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0 ]
/build/source/CLI/CLI.csproj : error NU1102:   - Found 0 version(s) in /nix/store/i2h405xxykpm95l1qwklq19cjjpvhgl2-dotnet-sdk-11.0.101/share/dotnet/library-packs
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102: Unable to find package System.IO.Hashing with version (&gt;= 11.0.1) [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0 ] [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 0 version(s) in /nix/store/i2h405xxykpm95l1qwklq19cjjpvhgl2-dotnet-sdk-11.0.101/share/dotnet/library-packs [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102: Unable to find package System.Numerics.Tensors with version (&gt;= 11.0.1) [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0 ] [/build/source/CLI/CLI.csproj]
/build/source/ValveResourceFormat/ValveResourceFormat.csproj : error NU1102:   - Found 0 version(s) in /nix/store/i2h405xxykpm95l1qwklq19cjjpvhgl2-dotnet-sdk-11.0.101/share/dotnet/library-packs [/build/source/CLI/CLI.csproj]
  Restored /build/source/Misc/SourceGenerators/SourceGenerators.csproj (in 488 ms).
  Failed to restore /build/source/ValveResourceFormat/ValveResourceFormat.csproj (in 453 ms).
  Failed to restore /build/source/CLI/CLI.csproj (in 454 ms).</pre>
