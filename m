From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcalc: init at 1.23
Date: Sat, 14 Apr 2018 08:13:29 +0000
Message-ID: <38796.c381312466@nixpkgs.nixlore.dev>
In-Reply-To: <38796@nixpkgs.nixlore.dev>
References: <38796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38796#issuecomment-381312466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38796&attempt_id=6d1f04bd-1128-47f7-b5e0-ba2349f42b2a)

The following builds were skipped because they don't evaluate on x86_64-linux: lcalc

Partial log (click to expand)
```
Cannot nix-instantiate `lcalc' because:
error: while evaluating ‘callPackageWith’ at /home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix:113:35, called from /home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/top-level/all-packages.nix:19817:11:
while evaluating ‘makeOverridable’ at /home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix:72:24, called from /home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/customisation.nix:117:8:
undefined variable ‘placeholder’ at /home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/pkgs/development/libraries/science/math/lcalc/default.nix:63:16

```
