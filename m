From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.kazoo: 2.2.1 -> 2.5.0
Date: Wed, 24 Oct 2018 08:03:28 +0000
Message-ID: <48970.c432554229@nixpkgs.nixlore.dev>
In-Reply-To: <48970@nixpkgs.nixlore.dev>
References: <48970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48970#issuecomment-432554229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48970&attempt_id=269505f8-54a1-4a9c-91d5-e8b1ae5a7a9e)

The following builds were skipped because they don't evaluate on aarch64-linux: python36Packages.kazoo

Partial log (click to expand)
```
Cannot nix-instantiate `python36Packages.kazoo' because:
error: while evaluating the attribute 'buildInputs' of the derivation 'python3.6-kazoo-2.5.0' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:178:11:
while evaluating the attribute 'buildInputs' of the derivation 'openjdk-8u181b13' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:178:11:
while evaluating the attribute 'buildCommand' of the derivation 'openjdk-bootstrap' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:178:11:
No bootstrap for system

```
