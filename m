From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preview: add Shenandoah GC to openjdk packages by default
Date: Sat, 24 Mar 2018 03:05:58 +0000
Message-ID: <37722.c375842183@nixpkgs.nixlore.dev>
In-Reply-To: <37722@nixpkgs.nixlore.dev>
References: <37722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37722#issuecomment-375842183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37722&attempt_id=41d4e2bb-af01-48d3-b88a-1f051f16d470)

The following builds were skipped because they don't evaluate on aarch64-linux: openjdk9

Partial log (click to expand)
```
Cannot nix-instantiate `openjdk9' because:
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'openjdk-9.0.4-b12' at [1m/var/lib/gc-of-borg/nix-test-rs-9/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-9/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildInputs' of the derivation 'openjdk-8u172b02' at [1m/var/lib/gc-of-borg/nix-test-rs-9/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-9/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildCommand' of the derivation 'openjdk-bootstrap' at [1m/var/lib/gc-of-borg/nix-test-rs-9/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-9/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
No bootstrap for system

```
