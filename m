From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.17.11 -> 3.18.3
Date: Sun, 29 Apr 2018 19:28:31 +0000
Message-ID: <39625.c385275160@nixpkgs.nixlore.dev>
In-Reply-To: <39625@nixpkgs.nixlore.dev>
References: <39625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39625#issuecomment-385275160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39625&attempt_id=88b07ed1-c145-4015-bf05-086ea13629dc)

The following builds were skipped because they don't evaluate on aarch64-linux: hplip, hplipWithPlugin, hplipWithPlugin_3_16_11

Partial log (click to expand)
```
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/lib/customisation.nix[0m:78:29:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/pkgs/misc/drivers/hplip/default.nix[0m:1:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/lib/customisation.nix[0m:74:12:
HPLIP not supported on aarch64-linux

Cannot nix-instantiate `hplipWithPlugin_3_16_11' because:
[31;1merror:[0m while evaluating 'override' at [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/lib/customisation.nix[0m:78:20, called from [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/pkgs/top-level/all-packages.nix[0m:20641:29:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/lib/customisation.nix[0m:78:29:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/pkgs/misc/drivers/hplip/default.nix[0m:1:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/lib/customisation.nix[0m:74:12:
HPLIP not supported on aarch64-linux

```
