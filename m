From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: 1.8.2 -> 1.8.4
Date: Sat, 26 May 2018 21:18:31 +0000
Message-ID: <41114.c392288726@nixpkgs.nixlore.dev>
In-Reply-To: <41114@nixpkgs.nixlore.dev>
References: <41114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41114#issuecomment-392288726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41114&attempt_id=a7bb7eb9-b8be-42af-9f34-1aaab300eb68)

The following builds were skipped because they don't evaluate on aarch64-linux: lazarus

Partial log (click to expand)
```
Cannot nix-instantiate `lazarus' because:
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'lazarus-1.8.4' at [1m/var/lib/gc-of-borg/nix-test-rs-7/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-7/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildInputs' of the derivation 'fpc-3.0.0' at [1m/var/lib/gc-of-borg/nix-test-rs-7/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-7/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'src' of the derivation 'fpc-2.6.0-binary' at [1m/var/lib/gc-of-borg/nix-test-rs-7/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-7/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
Not supported on aarch64-linux.

```
