From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Yade: init at 2017.01a
Date: Sat, 21 Apr 2018 20:43:50 +0000
Message-ID: <26873.c383328268@nixpkgs.nixlore.dev>
In-Reply-To: <26873@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873#issuecomment-383328268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26873&attempt_id=50be38bc-8a93-41a5-bd96-339cab17b62d)

The following builds were skipped because they don't evaluate on x86_64-linux: yade

Partial log (click to expand)
```
Cannot nix-instantiate `yade' because:
[31;1merror:[0m while evaluating 'callPackageWith' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix[0m:113:35, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/top-level/all-packages.nix[0m:19987:10:
while evaluating 'makeOverridable' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix[0m:72:24, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix[0m:117:8:
undefined variable 'unzip' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/applications/science/physics/yade/default.nix[0m:19:23

```
