From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180222 -> 2.0.20180410
Date: Thu, 12 Apr 2018 12:41:13 +0000
Message-ID: <38843.c380791025@nixpkgs.nixlore.dev>
In-Reply-To: <38843@nixpkgs.nixlore.dev>
References: <38843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38843#issuecomment-380791025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38843&attempt_id=b487c38e-7e92-4c49-a505-71cb28fdb8bd)

The following builds were skipped because they don't evaluate on x86_64-darwin: miniupnpd

Partial log (click to expand)
```
Cannot nix-instantiate `miniupnpd' because:
[31;1merror:[0m while evaluating 'callPackageWith' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:113:35, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/all-packages.nix[0m:3685:15:
while evaluating 'makeOverridable' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:72:24, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/tools/networking/miniupnpd/default.nix[0m:1:1, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:74:12:
assertion failed at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/tools/networking/miniupnpd/default.nix[0m:3:1

```
