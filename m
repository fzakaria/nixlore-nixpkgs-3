From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mawled: init at 20170517
Date: Sat, 21 Apr 2018 20:55:14 +0000
Message-ID: <25858.c383329338@nixpkgs.nixlore.dev>
In-Reply-To: <25858@nixpkgs.nixlore.dev>
References: <25858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25858#issuecomment-383329338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25858&attempt_id=11929430-6ded-4f74-a8dc-eefc4752803c)

The following builds were skipped because they don't evaluate on x86_64-linux: mawled

Partial log (click to expand)
```
Cannot nix-instantiate `mawled' because:
[31;1merror:[0m while evaluating 'callPackageWith' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix[0m:113:35, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/top-level/all-packages.nix[0m:1321:12:
while evaluating 'makeOverridable' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix[0m:72:24, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/applications/window-managers/mawled/default.nix[0m:1:1, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix[0m:74:12:
while evaluating 'mkDerivation' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/stdenv/generic/make-derivation.nix[0m:15:5, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/applications/window-managers/mawled/default.nix[0m:5:4:
value is a string while a list was expected, at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/stdenv/generic/make-derivation.nix[0m:78:95

```
