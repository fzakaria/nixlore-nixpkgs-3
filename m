From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180410 -> 2.0.20180422
Date: Mon, 30 Apr 2018 22:03:45 +0000
Message-ID: <39760.c385542556@nixpkgs.nixlore.dev>
In-Reply-To: <39760@nixpkgs.nixlore.dev>
References: <39760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39760#issuecomment-385542556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39760&attempt_id=6dd3712c-e86b-4d67-838d-4dc78730c0db)

The following builds were skipped because they don't evaluate on x86_64-darwin: miniupnpd

Partial log (click to expand)
```
Cannot nix-instantiate `miniupnpd' because:
[31;1merror:[0m while evaluating 'callPackageWith' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:113:35, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/all-packages.nix[0m:3717:15:
while evaluating 'makeOverridable' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:72:24, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/tools/networking/miniupnpd/default.nix[0m:1:1, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:74:12:
assertion failed at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/tools/networking/miniupnpd/default.nix[0m:3:1

```
