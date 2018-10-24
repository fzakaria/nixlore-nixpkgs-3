From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.i3ipc: 1.4.0 -> 1.5.1
Date: Wed, 24 Oct 2018 15:49:31 +0000
Message-ID: <49027.c432714445@nixpkgs.nixlore.dev>
In-Reply-To: <49027@nixpkgs.nixlore.dev>
References: <49027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49027#issuecomment-432714445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49027&attempt_id=ea8ab580-6977-43a1-a197-1a504673dd5e)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.i3ipc

Partial log (click to expand)
```
Cannot nix-instantiate `python36Packages.i3ipc' because:
error: while evaluating the attribute 'buildInputs' of the derivation 'python3.6-i3ipc-1.5.1' at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndndx-vm/pkgs/stdenv/generic/make-derivation.nix:178:11:
while evaluating the derivation attribute 'name' at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndndx-vm/pkgs/stdenv/generic/make-derivation.nix:178:11:
assertion failed at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndndx-vm/pkgs/stdenv/generic/make-derivation.nix:178:18

```
