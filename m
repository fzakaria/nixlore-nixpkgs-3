From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] android sdk, libibert, libbfd: Clean ups
Date: Sat, 24 Feb 2018 03:22:39 +0000
Message-ID: <35441.c368195084@nixpkgs.nixlore.dev>
In-Reply-To: <35441@nixpkgs.nixlore.dev>
References: <35441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35441#issuecomment-368195084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35441&attempt_id=73a32e3f-dd18-4132-8487-451f31ad74e6)

Partial log (click to expand)
```
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'openjdk-8u172b02' at [1m/var/lib/gc-of-borg/nix-test-rs-3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-3/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildCommand' of the derivation 'openjdk-bootstrap' at [1m/var/lib/gc-of-borg/nix-test-rs-3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-3/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
No bootstrap for system
```
