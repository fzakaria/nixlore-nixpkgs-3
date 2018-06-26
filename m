From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: remove unused 2.26 patch series
Date: Tue, 26 Jun 2018 16:06:47 +0000
Message-ID: <42616.c400368636@nixpkgs.nixlore.dev>
In-Reply-To: <42616@nixpkgs.nixlore.dev>
References: <42616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42616#issuecomment-400368636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42616&attempt_id=34a59ae3-1883-4c98-88e1-2b825ccd8b8d)

The following builds were skipped because they don't evaluate on x86_64-darwin: glibc

Partial log (click to expand)
```
Cannot nix-instantiate `glibc' because:
[31;1merror:[0m while evaluating 'callPackageWith' at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/lib/customisation.nix[0m:113:35, called from [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/top-level/all-packages.nix[0m:9255:11:
while evaluating 'makeOverridable' at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/lib/customisation.nix[0m:72:24, called from [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/development/libraries/glibc/default.nix[0m:1:1, called from [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/lib/customisation.nix[0m:74:12:
assertion failed at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/development/libraries/glibc/default.nix[0m:8:1

```
