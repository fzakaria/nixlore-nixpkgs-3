From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine updates
Date: Wed, 30 May 2018 17:17:05 +0000
Message-ID: <41204.c393244342@nixpkgs.nixlore.dev>
In-Reply-To: <41204@nixpkgs.nixlore.dev>
References: <41204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41204#issuecomment-393244342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41204&attempt_id=d32373dd-2777-49a7-b3cb-f31416d4bccd)

The following builds were skipped because they don't evaluate on aarch64-linux: winetricks

Partial log (click to expand)
```
[31;1merror:[0m while evaluating the attribute 'pathAdd' of the derivation 'winetricks-20180513' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/stdenv/generic/make-derivation.nix[0m:170:11:
while evaluating 'concatMapStringsSep' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/lib/strings.nix[0m:64:33, called from [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/misc/emulators/wine/winetricks.nix[0m:12:13:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/misc/emulators/wine/winetricks.nix[0m:12:49, called from undefined position:
while evaluating the attribute 'full' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/top-level/wine-packages.nix[0m:30:3:
while evaluating 'callPackageWith' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/lib/customisation.nix[0m:113:35, called from [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/top-level/wine-packages.nix[0m:4:13:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/misc/emulators/wine/default.nix[0m:9:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/lib/customisation.nix[0m:74:12:
while evaluating 'wine-build' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/misc/emulators/wine/default.nix[0m:47:25, called from [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/misc/emulators/wine/default.nix[0m:66:3:
callPackage_i686 not supported on system 'aarch64-linux'

```
