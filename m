From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgdiplus: 6.0.2 -> 6.0.4
Date: Sat, 26 Oct 2019 01:30:50 +0000
Message-ID: <71666.r307503995@nixpkgs.nixlore.dev>
In-Reply-To: <71666@nixpkgs.nixlore.dev>
References: <71666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71666#pullrequestreview-307503995
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (3 broken on master)

```
[161 built (2 failed), 426 copied (1301.5 MiB), 696.8 MiB DL]
error: build of '/nix/store/4zb98lk4dv595gw16lpsc6n19nkc1bg6-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71666
9 package are marked as broken and were skipped:
dotnetPackages.ExtCore gdata-sharp gtk-sharp-3_0 monodevelop notify-sharp python27Packages.pythonnet python37Packages.pythonnet python38Packages.pythonnet ue4

3 package failed to build:
dotnetPackages.FSharpAutoComplete dotnetPackages.FSharpCompilerService lutris

140 package were build:
avrdudess boogie ckan convchain dafny dbus-sharp-1_0 dbus-sharp-2_0 dbus-sharp-glib-1_0 dbus-sharp-glib-2_0 dotnetPackages.Autofac dotnetPackages.Deedle dotnetPackages.ExcelDna dotnetPackages.ExcelDnaRegistration dotnetPackages.FSharpCompilerCodeDom dotnetPackages.FSharpCompilerTools dotnetPackages.FSharpCore302 dotnetPackages.FSharpCore3125 dotnetPackages.FSharpCore4001 dotnetPackages.FSharpCore4117 dotnetPackages.FSharpData dotnetPackages.FSharpData225 dotnetPackages.FSharpDataSQLProvider dotnetPackages.FSharpFormatting dotnetPackages.Fake dotnetPackages.Fantomas dotnetPackages.FsCheck dotnetPackages.FsCheck262 dotnetPackages.FsCheckNunit dotnetPackages.FsLexYacc dotnetPackages.FsLexYacc706 dotnetPackages.FsLexYaccRuntime dotnetPackages.FsPickler dotnetPackages.FsUnit dotnetPackages.FuzzyLogicLibrary dotnetPackages.GitVersionTree dotnetPackages.MathNetNumerics dotnetPackages.MaxMindDb dotnetPackages.MaxMindGeoIP2 dotnetPackages.MicrosoftDiaSymReader dotnetPackages.MicrosoftDiaSymReaderPortablePdb dotnetPackages.MonoAddins dotnetPackages.MonoNat dotnetPackages.NDeskOptions dotnetPackages.NUnit dotnetPackages.NUnit3 dotnetPackages.NUnit350 dotnetPackages.NUnitConsole dotnetPackages.NUnitRunners dotnetPackages.NewtonsoftJson dotnetPackages.Nuget dotnetPackages.OpenNAT dotnetPackages.Paket dotnetPackages.Projekt dotnetPackages.RestSharp dotnetPackages.SharpFont dotnetPackages.SharpZipLib dotnetPackages.SmartIrc4net dotnetPackages.StyleCopMSBuild dotnetPackages.StyleCopPlusMSBuild dotnetPackages.Suave dotnetPackages.SystemCollectionsImmutable dotnetPackages.SystemCollectionsImmutable131 dotnetPackages.SystemReflectionMetadata  src/azureml-core/azureml/_restclient dotnetPackages.SystemValueTuple dotnetPackages.UnionArgParser dotnetbuildhelpers duplicati eventstore foundationdb foundationdb51 foundationdb52 foundationdb60 fsharp fsharp41 gio-sharp gnome-sharp gtk-sharp-2_0 gtk-sharp-beans haskellPackages.clr-bindings haskellPackages.clr-host haxePackages.hxcs hyena keepass keepass-keeagent keepass-keepasshttp keepass-keepassrpc kodiPlugins.steam-launcher libgdiplus lidarr linux-steam-integration midisheetmusic mono mono-addins mono4 mono6 msbuild omnisharp-roslyn openra openraPackages.engines.bleed openraPackages.engines.playtest openraPackages.mods.ca openraPackages.mods.d2 openraPackages.mods.dr openraPackages.mods.gen openraPackages.mods.kknd openraPackages.mods.mw openraPackages.mods.ra2 openraPackages.mods.raclassic openraPackages.mods.rv openraPackages.mods.sp openraPackages.mods.ss openraPackages.mods.ura openraPackages.mods.yr pash pdfmod pinta python27Packages.foundationdb51 python27Packages.foundationdb52 python27Packages.foundationdb60 python27Packages.foundationdb61 python37Packages.foundationdb51 python37Packages.foundationdb52 python37Packages.foundationdb60 python37Packages.foundationdb61 python38Packages.foundationdb51 python38Packages.foundationdb52 python38Packages.foundationdb60 python38Packages.foundationdb61 radarr scallion sonarr steam steam-run steam-run-native steamcmd supertux-editor syntex taglib-sharp tomboy wavefunctioncollapse
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
