From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .NET 8/9 are EOL
Date: Thu, 26 Nov 2026 04:04:07 +0000
Message-ID: <593430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593430
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126040407.MA-9Z6fq6YAOcAuVHYBlT60rydKg_sZae54bTPdnhx4@z>

.NET 8 and 9 went EOL on 10 November 2026.[^1] As in NixOS/nixpkgs#202572 and NixOS/nixpkgs#326335, we should update or patch the packages that still use either version so we can drop the old SDKs and runtimes.

## Packages

### .NET 8

- [x] `pkgs/by-name/al/alttpr-opentracker/package.nix`
  - #595116
- [x] `pkgs/by-name/am/am2rlauncher/package.nix`
  - #593743
- [x] `pkgs/by-name/ar/arcdps-log-manager/package.nix`
  - #607036
- [ ] `pkgs/by-name/au/audiothekar/package.nix`
- [x] `pkgs/by-name/av/avalonia-ilspy/package.nix`
  - #601123
- [ ] `pkgs/by-name/av/avalonia/package.nix`
- [ ] `pkgs/by-name/az/azure-artifacts-credprovider/package.nix`
- [ ] `pkgs/by-name/bi/bicep-lsp/package.nix`
- [ ] `pkgs/by-name/bi/bililiverecorder/package.nix`
- [ ] `pkgs/by-name/bl/blendfarm/package.nix`
- [ ] `pkgs/by-name/bo/boogie/package.nix`
- [x] `pkgs/by-name/ce/celeste64/package.nix`
  - #607037
- [ ] `pkgs/by-name/cl/clps2c-compiler/package.nix`
- [ ] `pkgs/by-name/cs/csharprepl/package.nix`
- [ ] `pkgs/by-name/da/dafny/package.nix`
- [ ] `pkgs/by-name/de/denaro/package.nix`
- [x] `pkgs/by-name/do/docfx/package.nix`
  - #593433
- [ ] `pkgs/by-name/ev/eventstore/package.nix`
- [x] `pkgs/by-name/fa/famistudio/package.nix`
  - #607032
- [ ] `pkgs/by-name/fo/formula/package.nix`
- [x] `pkgs/by-name/fr/fracjson/package.nix`
  - #594371 
- [ ] `pkgs/by-name/gh/gh-gei/package.nix`
- [ ] `pkgs/by-name/gi/github-runner/package.nix`
- [ ] `pkgs/development/tools/godot/default.nix`
- [x] `pkgs/by-name/he/hedgemodmanager/package.nix`
  - #593726 
- [ ] `pkgs/by-name/il/ilspycmd/package.nix`
- [ ] `pkgs/by-name/im/imewlconverter/package.nix`
- [x] `pkgs/by-name/in/inklecate/package.nix`
  - #607022
- [ ] `pkgs/by-name/ju/juniper/package.nix`
- [ ] `pkgs/by-name/kr/kryptor/package.nix`
- [ ] `pkgs/by-name/li/lidarr/package.nix`
- [ ] `pkgs/by-name/lu/luarenamer/package.nix`
- [ ] `pkgs/by-name/me/mesen/package.nix`
- [ ] `pkgs/by-name/mq/mqttmultimeter/package.nix`
- [ ] `pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix`
- [ ] `pkgs/by-name/ms/msgraph-cli/package.nix`
- [x] `pkgs/by-name/ol/olympus-unwrapped/package.nix`
  - #607029
- [ ] `pkgs/by-name/op/openra/package.nix`
- [x] `pkgs/by-name/pi/pinta/package.nix`
  - #594582
- [ ] `pkgs/by-name/pi/pixieditor/package.nix`
- [x] `pkgs/by-name/ps/ps2patchelf/package.nix`
  - #593761
- [x] `pkgs/by-name/re/renode-bin/package.nix`
  - #593577
- [x] `pkgs/by-name/re/retrospy/package.nix`
  - #607028
- [ ] `pkgs/by-name/ro/roslyn-ls/package.nix`
- [ ] `pkgs/by-name/sb/sbom-tool/package.nix`
- [x] `pkgs/by-name/sc/scarab/package.nix`
  - #594666
- [ ] `pkgs/by-name/sh/shoko/package.nix`
- [x] `pkgs/by-name/sk/skeditor/package.nix`
  - #603448
- [ ] `pkgs/by-name/sl/slsk-batchdl/package.nix`
- [ ] `pkgs/by-name/sm/smtp4dev/package.nix`
- [x] `pkgs/by-name/st/steam-lancache-prefill/package.nix`
  - #607018
- [ ] `pkgs/by-name/ta/tagger/package.nix`
- [x] `pkgs/by-name/to/tone/package.nix`
  - #596038
- [ ] `pkgs/by-name/to/torrentstream/package.nix`
- [x] `pkgs/by-name/vr/vrcadvert/package.nix`
  - #607023
- [ ] `pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix`
- [x] `pkgs/by-name/wi/wiseunpacker/package.nix`
  - #593867

### .NET 9

- [x] `pkgs/by-name/bi/binary-object-scanner/package.nix`
  - #607039
- [x] `pkgs/by-name/bs/bs-manager/package.nix`
  - #593980 
- [x] `pkgs/by-name/de/depotdownloader/package.nix`
  - #607019
- [ ] `pkgs/by-name/do/dotnet-repl/package.nix`
- [x] `pkgs/by-name/ja/jackett/package.nix`
  - #593445
- [x] `pkgs/by-name/lu/lumafly/package.nix`
  - #594677
- [ ] `pkgs/by-name/ma/marksman/package.nix`
- [x] `pkgs/by-name/me/melonloader-installer/package.nix`
  - #607034
- [ ] `pkgs/by-name/pa/pablodraw/package.nix`
- [ ] `pkgs/by-name/pa/patchcil/package.nix`
- [x] `pkgs/by-name/pu/pupdate/package.nix`
  - #593942
- [ ] `pkgs/by-name/ro/rockstarlang/package.nix`
- [x] `pkgs/by-name/ry/ryubing/package.nix`
  - #599676
- [x] `pkgs/by-name/tk/tkmm/package.nix`
  - #593813
- [ ] `pkgs/by-name/ts/tshock/package.nix`
- [ ] `pkgs/by-name/wi/windmill/package.nix`
- [x] `pkgs/by-name/xi/xivlauncher/package.nix`
  - #607027
- [x] `pkgs/by-name/ya/yarnspinner-console/package.nix`
  - #607021

### .NET 8 and 9

- [x] `pkgs/by-name/az/azure-functions-core-tools/package.nix`
  - #596441
- [ ] `pkgs/by-name/ed/eddie/package.nix`
- [ ] `pkgs/by-name/ev/everest/package.nix`
- [ ] `pkgs/by-name/ga/garnet/package.nix`
- [ ] `pkgs/by-name/gr/grayjay/package.nix`
- [ ] `pkgs/by-name/ms/msbuild/package.nix`
- [ ] `pkgs/by-name/ne/networkminer/package.nix`
- [ ] `pkgs/by-name/ro/roslyn/package.nix`
- [ ] `pkgs/by-name/rz/rzls/package.nix`
- [ ] `pkgs/by-name/sp/spotlight-downloader/package.nix`
- [ ] `pkgs/by-name/ul/ultimate-doom-builder/package.nix`
- [ ] `pkgs/by-name/uv/uvtools/package.nix`

### Default .NET 8 aliases

- [ ] `pkgs/by-name/av/avdump3/package.nix`
- [x] `pkgs/by-name/bm/bms-to-osu/package.nix`
  - #596971
- [x] `pkgs/by-name/ce/certdump/package.nix`
  - #596961
- [ ] `pkgs/by-name/ci/ciderpress2/package.nix`
- [x] `pkgs/by-name/cr/crosspatch/package.nix`
  - #596990 
- [x] `pkgs/by-name/cs/csharpier/package.nix`
  - #596103 
- [x] `pkgs/by-name/do/dotnet-ef/package.nix`
  - #596931
- [x] `pkgs/by-name/do/dotnet-outdated/package.nix`
  - NixOS/nixpkgs#593445
- [ ] `pkgs/by-name/fa/fantomas/package.nix`
- [x] `pkgs/by-name/fs/fsharplint/package.nix`
  - #596113
- [ ] `pkgs/development/tools/godot/3/mono/default.nix`
- [x] `pkgs/by-name/li/liborbispkg-pkgtool/package.nix`
  - #607024
- [x] `pkgs/by-name/ob/obj2tiles/package.nix`
  - #596939
- [x] `pkgs/by-name/pb/pbm/package.nix`
  - #596947
- [ ] `pkgs/by-name/qb/qbittorrent-cli/package.nix`
- [ ] `pkgs/by-name/re/readarr/package.nix`
- [x] `pkgs/by-name/up/upgrade-assistant/package.nix`
  - #596950

## Others

- [ ] `pkgs/by-name/pr/pre-commit/package.nix` uses SDK 8 in its checks
  - NixOS/nixpkgs#520186
  - `jj-pre-push`, `tt-smi`, and `tt-system-tools` pick this up through `pre-commit`.
- [ ] Godot's SDK override tests use SDK 9. The `roslyn-ls` SDK handshake tests use 8 and 9.
- [ ] `celestegame` with `withEverest = true` uses the .NET 8 runtime and normally builds `everest`, which uses both versions.
- [ ] `dyalog` with `dotnetSupport = true` uses the source-built .NET 8 SDK.
- [x] `nexusmods-app` and `nexusmods-app-unfree` still use .NET 9. Both were already marked insecure before the draft.
  - #530186

[^1]: https://devblogs.microsoft.com/dotnet/dotnet-8-9-end-of-support/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593430
