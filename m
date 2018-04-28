From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.17.11 -> 3.18.3
Date: Sat, 28 Apr 2018 08:41:33 +0000
Message-ID: <39625.c385153575@nixpkgs.nixlore.dev>
In-Reply-To: <39625@nixpkgs.nixlore.dev>
References: <39625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39625#issuecomment-385153575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39625&attempt_id=915d8a72-6fb5-4170-a361-a6249d12efbc)

The following builds were skipped because they don't evaluate on aarch64-linux: hplipWithPlugin_3_16_11, hplip, hplipWithPlugin

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


Cannot nix-instantiate `hplipWithPlugin' because:
[31;1merror:[0m while evaluating 'override' at [1m/var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/lib/customisation.nix[0m:78:20, called from [1m/var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/pkgs/top-level/all-packages.nix[0m:20622:21:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/lib/customisation.nix[0m:78:29:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/pkgs/misc/drivers/hplip/default.nix[0m:1:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/lib/customisation.nix[0m:74:12:
HPLIP not supported on aarch64-linux

```
