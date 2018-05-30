From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine updates
Date: Wed, 30 May 2018 17:16:48 +0000
Message-ID: <41204.c393244212@nixpkgs.nixlore.dev>
In-Reply-To: <41204@nixpkgs.nixlore.dev>
References: <41204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41204#issuecomment-393244212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41204&attempt_id=bfa4b543-f6fa-4a88-b184-ffec23f2b20d)

The following builds were skipped because they don't evaluate on aarch64-linux: winePackages

Partial log (click to expand)
```
Cannot nix-instantiate `winePackages' because:
[31;1merror:[0m while evaluating 'callPackageWith' at [1m/var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/lib/customisation.nix[0m:113:35, called from [1m/var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/top-level/wine-packages.nix[0m:4:13:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/misc/emulators/wine/default.nix[0m:9:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/lib/customisation.nix[0m:74:12:
while evaluating 'wine-build' at [1m/var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/misc/emulators/wine/default.nix[0m:47:25, called from [1m/var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/misc/emulators/wine/default.nix[0m:66:3:
callPackage_i686 not supported on system 'aarch64-linux'

```
