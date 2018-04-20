From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: wineStaging -> wine-staging, add wine-development, use full scheme for wine-stable
Date: Fri, 20 Apr 2018 10:13:57 +0000
Message-ID: <33596.c383051918@nixpkgs.nixlore.dev>
In-Reply-To: <33596@nixpkgs.nixlore.dev>
References: <33596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33596#issuecomment-383051918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33596&attempt_id=447daf75-df6c-4937-af75-bb3a0796accc)

The following builds were skipped because they don't evaluate on aarch64-linux: wine

Partial log (click to expand)
```
Cannot nix-instantiate `wine' because:
[31;1merror:[0m while evaluating the attribute 'full' at [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/top-level/all-packages.nix[0m:21024:5:
while evaluating 'callPackageWith' at [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/lib/customisation.nix[0m:113:35, called from [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/top-level/all-packages.nix[0m:20999:15:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/misc/emulators/wine/default.nix[0m:9:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/lib/customisation.nix[0m:74:12:
while evaluating 'wine-build' at [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/misc/emulators/wine/default.nix[0m:45:25, called from [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/misc/emulators/wine/default.nix[0m:64:3:
callPackage_i686 not supported on system 'aarch64-linux'

```
