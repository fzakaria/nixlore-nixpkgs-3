From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiftPackages.swift-build: fix code signing on Darwin
Date: Sun, 20 Dec 2026 04:09:47 +0000
Message-ID: <604832.c7880251132@nixpkgs.nixlore.dev>
In-Reply-To: <604832@nixpkgs.nixlore.dev>
References: <604832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604832#issuecomment-7880251132
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604832 --additional-package swiftPackages.swiftpm.tests`
Commit: `9419d6d90ff2b4d9d2545913108e08b448a78b7d`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- swiftPackages.swiftpm.tests.backdeploy-references-stdlib
- swiftPackages.swiftpm.tests.swift-testing

  ❌ 5 packages failed to build:

- mask
- swift-format (swiftPackages.swift-format)
- swiftPackages.swift-docc
- swiftformat
- swiftPackages.swiftly

  ✅ 11 packages built:

- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift (swiftPackages.swift)
- protoc-gen-swift
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
- open-apple-macros
- age-plugin-se
- cgtcalc
- swiftPackages.swift-build
- unxip
- xtool
- swiftpm (swiftPackages.swiftpm)

---
### `aarch64-linux`

  ⏩ 2 packages marked as broken and skipped:

- swiftPackages.swiftpm.tests.swift-testing
- swiftPackages.swiftpm.tests.backdeploy-references-stdlib

  ❌ 15 packages failed to build:

- swiftpm (swiftPackages.swiftpm)
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift (swiftPackages.swift)
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
- protoc-gen-swift
- unxip
- mask
- swiftformat
- age-plugin-se
- swiftPackages.swiftly
- swift-format (swiftPackages.swift-format)
- cgtcalc
- swiftPackages.swift-docc
- open-apple-macros
- xtool

  ✅ 1 package built:

- swiftPackages.swift-build

---
### `aarch64-darwin`

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 76 packages failed to build:

- archisteamfarm
- binary-object-scanner
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- csharp-ls
- container
- csharpier
- crossmacro
- bicep
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-repl
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0_3xx, dotnetCorePackages.sdk_9_0)
- depotdownloader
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
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- discordchatexporter-desktop
- downkyicore
- bicep-lsp
- garnet
- fracjson
- fluux-messenger
- azure-functions-core-tools
- ilspycmd
- patchcil
- marksman
- tests.dotnet.cross-target.sdk_9_0
- roslyn
- sonarr
- python313Packages.clr-loader
- python313Packages.pythonnet
- radarr
- switchfin
- flet-client-flutter
- rzls
- tone
- openutau
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tshock
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.final-attrs.check-output
- roslyn-ls
- msbuild
- spotlight-downloader
- ryubing
- vscode-extensions.ms-azuretools.vscode-bicep

  ✅ 2 tests built:

- swiftPackages.swiftpm.tests.swift-testing
- swiftPackages.swiftpm.tests.backdeploy-references-stdlib

  ✅ 277 packages built:

- _64gram
- alt-tab-macos
- airdrop-cli
- autokbisw
- asn1scc
- ayugram-desktop
- apps2samsung
- bms-to-osu
- anilibria-winmaclinux
- assetripper
- ciderpress2
- cherry-studio
- azure-artifacts-credprovider
- age-plugin-se
- cgtcalc
- anki
- clps2c-compiler
- blendfarm
- cyclonedx-cli
- csharprepl
- dark-mode-notify
- dependency-track
- btcpayserver-altcoins
- desktoppr
- discordchatexporter-cli
- docfx
- dockutil
- dotnet-aspnetcore (dotnet-aspnetcore_10, dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- dotnet-aspnetcore_8 (dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dafny
- dotnet-outdated
- dotnet-runtime (dotnet-runtime_10, dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_8 (dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-sdk (dotnet-sdk_10, dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-sdk_8 (dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnet-ef
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- btcpayserver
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
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- empire-compiler
- ethernet-connection-status
- fable
- famistudio
- fantomas
- feishin
- ersatztv
- cleanuparr
- boogie (dotnetPackages.Boogie)
- fsharplint
- gh-gei
- formula
- folia-major
- git-credential-manager
- handy
- helion
- duplicati
- github-runner
- imewlconverter
- evelens
- fsautocomplete
- inklecate
- godot_4_8-mono (godotPackages_4_8.godot-mono)
- jellyfin-desktop
- ff2mpv
- jellyfin
- gonic
- cplay-ng
- ff2mpv-go
- immichframe
- liborbispkg-pkgtool
- invidtui
- gophertube
- jellyfin-tui
- ani-cli
- macism
- jftui
- curseradio
- lubelogger
- luarenamer
- dmlive
- materialgram
- gtk-pipe-viewer
- mpv
- mpv-unwrapped
- kotatogram-desktop
- godot-mono (godot_4_7-mono, godotPackages_4_7.godot-mono, godot_4-mono)
- needle
- obj2tiles
- narchive
- bilibili-tui
- nbxplorer
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- jackett
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- n-m3u8dl-re
- mov-cli
- msbuild-structured-log-viewer
- knossosnet
- obs-studio
- obs-studio-plugins.obs-aitum-stream-suite
- mnemosyne
- juniper
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.pixel-art
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-aitum-multistream
- pam-watchid
- open-apple-macros
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-backgroundremoval
- powertop-macos
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-replay-source
- protoc-gen-swift
- obs-studio-plugins.obs-text-pthread
- ps2patchelf
- jj-pre-push
- obs-studio-plugins.obs-hyperion
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
- pre-commit
- ostui
- python314Packages.anki-mac-helper
- python314Packages.mpv
- puyotools
- python314Packages.anki-audio
- obs-studio-plugins.obs-3d-effect
- pipe-viewer
- obs-studio-plugins.obs-dvd-screensaver
- mpf-check
- hydrus
- mask
- obs-studio-plugins.obs-media-controls
- rectangle
- netcoredbg
- rockstarlang
- sentry-cli
- officecli
- radioboat
- lidarr
- redumper-gui
- python313Packages.mpv
- mesen
- somafm-cli
- lumafly
- recyclarr
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- space-rabbit
- radio-cli
- slsk-batchdl
- sockseek
- seq-cli
- supersonic
- swift (swiftPackages.swift)
- swift-format (swiftPackages.swift-format)
- swiftPackages.swift-build
- steam-lancache-prefill
- msgraph-cli
- swiftpm (swiftPackages.swiftpm)
- swiftPackages.swift-docc
- swiftformat
- stats
- swiftPackages.swiftly
- telegram-desktop
- python313Packages.anki-audio
- swipeaerospace
- python313Packages.anki-mac-helper
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.cross-target.sdk_8_0
- prowlarr
- tests.dotnet.use-dotnet-from-env.without-fallback
- termusic
- libation
- pinta
- ki-ng
- unxip
- upgrade-assistant
- vrcadvert
- undertalemodcli
- vzvm
- sbom-tool
- smtp4dev
- ss14-launcher
- wiseunpacker
- xcodegen
- torrentstream
- wtwitch
- sourcegit
- ytui-music
- youtube-tui
- skeditor
- omnisharp-roslyn
- yafc-ce
- tests.dotnet.final-attrs.output-matches-const
- xcodes
- whisparr (whisparr_2)
- whisparr_3
- vicinae
- ytfzf
- xtool
- jellytui
- shoko
- tkmm
- darwin.linux-builder-vz

---

mask
<pre>https://cache.nixos.org/nar/15p24r1rksisjixpnk5cr9rvr9v7fa886k1gjm3zb0dgy1srqz01.nar.zst
https://cache.nixos.org/nar/0zfb798wmafzhifwgn6ddks44w2by9fa4xzg9l89w8biw05952pm.nar.zst
https://cache.nixos.org/nar/0ljrvy9br9bhrxlmddc1mkbbxwr11vrpjyicjd9bv8xr5glwgb1s.nar.zst
https://cache.nixos.org/nar/0v8vnlzy81m7n7xdc5aqf3j609i43kn0xdc1x3v8rjvksnvj9j48.nar.zst
https://cache.nixos.org/nar/1nvalp3dqpybxsdh7w2dwwg7hpxd71mlz10w0ngz2c0gfxin04aj.nar.zst
https://cache.nixos.org/nar/09cimm10h0lwll0sz4vigvi6zfxm33g6hzak9nhncimx44r0f124.nar.zst
https://cache.nixos.org/nar/08v0hjfv1pfv1r4b6cdri8bynzvv2ws15zr1r74ban6q9qn1dv5z.nar.zst
https://cache.nixos.org/nar/0lqnx4jzp6hkqd788xcb1rl04v4c10757x4k5kd13rimlnbznnnd.nar.zst
https://cache.nixos.org/nar/10dqkw9r00nsa4mqajrvsy2jlji1bxg2rx8p6229vi3b0jvyk6zd.nar.zst
https://cache.nixos.org/nar/0d55lpdmg9aybrabcpsdrgammfd0pir7hf2204z8zpr0pzpnkrxf.nar.zst
https://cache.nixos.org/nar/04dvx29mb3lfqahl3amqlsjw7z5c1g72526niiychsg1nqm0v0rd.nar.zst
https://cache.nixos.org/nar/0dc091r9290znf4kyzgfa70ldsfi2w3ia0jfr9rn01rjlpar7lgh.nar.zst
https://cache.nixos.org/nar/1prn0aqd21y084pi6176kzn7f9xbhzf4mjwmz59azcj6yky292mh.nar.zst
https://cache.nixos.org/nar/09fbfp0b34568ndyi9l8qi4ghl59l7j2lzgcgdyr9n4p7vh84phk.nar.zst
https://cache.nixos.org/nar/1pm1i1ab9kk8lz7qcdsjwmln890z0kad6vwxmr6p4i8g3315d2z0.nar.zst
https://cache.nixos.org/nar/07gaa0w3ja0a1bqgal0p81q5x8vaara6380fny5287ah7nc0pg59.nar.zst
https://cache.nixos.org/nar/03ppyq2prkc0qi400440kbx2qv505g2akahwb9w9v630fph0y34p.nar.zst
https://cache.nixos.org/nar/106b9shpqs5v9j5ab8c9knjga9v7h16s9m8dq4yn5g70z89lq2sa.nar.zst
https://cache.nixos.org/nar/0ijgdyrfgf53jd8jkxaqx0na6gsh2hm6n44pjkdmr3sfwznh6x9z.nar.zst
https://cache.nixos.org/nar/0h1qyx9hcmkckrvqsbbzr7b2jpy00lhr8w67ffmmvpgzxzbqbpfb.nar.zst</pre>

---

swiftpm
<pre>
/build/source/Sources/PackageLoading/Target+PkgConfig.swift:330:25: warning: &#x27;RegEx&#x27; is deprecated: Use Swift `Regex` type instead [#DeprecatedDeclaration]
328 | /// See https://github.com/swiftlang/swift-package-manager/issues/6439 for details.
329 | public func patchSDKPaths(in flags: [String], to sdkRootPath: AbsolutePath) throws -&gt; [String] {
330 |     let sdkRegex = try! RegEx(pattern: #&quot;^.*\.sdk(\/.*|$)&quot;#)
    |                         `- warning: &#x27;RegEx&#x27; is deprecated: Use Swift `Regex` type instead [#DeprecatedDeclaration]
331 |
332 |     return try [&quot;-I&quot;, &quot;-L&quot;].reduce(flags) { (flags, flag) in

/build/source/Sources/PackageLoading/ToolsVersionParser.swift:640:26: warning: &#x27;RegEx&#x27; is deprecated: Use Swift `Regex` type instead [#DeprecatedDeclaration]
638 |             throw ToolsVersionParser.Error.inaccessiblePackage(path: packagePath, reason: String(describing: error))
639 |         }
640 |         let regex = try! RegEx(pattern: #&quot;^Package@swift-(\d+)(?:\.(\d+))?(?:\.(\d+))?.swift$&quot;#)
    |                          `- warning: &#x27;RegEx&#x27; is deprecated: Use Swift `Regex` type instead [#DeprecatedDeclaration]
641 |
642 |         // Collect all version-specific manifests at the given package path.

[#DeprecatedDeclaration]: &lt;https://docs.swift.org/compiler/documentation/diagnostics/deprecated-declaration&gt;
[#ImplementationOnlyDeprecated]: &lt;https://docs.swift.org/compiler/documentation/diagnostics/implementation-only-deprecated&gt;
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: warning: lib/libPackageLoading.so has a LOAD segment with RWX permissions</pre>

---
WARNING: Some logs were not included in this report: there were too many.
