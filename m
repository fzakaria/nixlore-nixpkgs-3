From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smlnj: 110.79 -> 110.84
Date: Sat, 17 Nov 2018 10:25:09 +0000
Message-ID: <50489.c439606339@nixpkgs.nixlore.dev>
In-Reply-To: <50489@nixpkgs.nixlore.dev>
References: <50489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50489#issuecomment-439606339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50489&attempt_id=4da301bf-48df-4fb8-b348-f08c64639b6f)

The following builds were skipped because they don't evaluate on aarch64-linux: manticore

Partial log (click to expand)
```
Cannot nix-instantiate `manticore' because:
error: while evaluating the attribute 'buildInputs' of the derivation 'manticore-2017.08.22' at /var/lib/gc-of-borg/nix-test-rs-11/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-11/pkgs/stdenv/generic/make-derivation.nix:180:11:
while evaluating 'getOutput' at /var/lib/gc-of-borg/nix-test-rs-11/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-11/lib/attrsets.nix:455:23, called from undefined position:
while evaluating anonymous function at /var/lib/gc-of-borg/nix-test-rs-11/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-11/pkgs/stdenv/generic/make-derivation.nix:128:17, called from undefined position:
i686 Linux package set can only be used with the x86 family.

```
