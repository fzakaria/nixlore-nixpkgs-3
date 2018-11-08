From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Thu, 08 Nov 2018 14:21:06 +0000
Message-ID: <49676.c437009518@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437009518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=b32b3d65-8381-4f68-9860-7cd6d461a321)

The following builds were skipped because they don't evaluate on x86_64-linux: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```
Cannot nix-instantiate `pythonPackages.gin-config' because:
error: while evaluating the attribute 'propogatedBuildInputs' of the derivation 'python2.7-gin-config-0.1.1.2' at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/stdenv/generic/make-derivation.nix:180:11:
cannot coerce a list to a string, at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/development/python-modules/gin-config/default.nix:21:27

Cannot nix-instantiate `python3Packages.gin-config' because:
error: while evaluating the attribute 'propogatedBuildInputs' of the derivation 'python3.6-gin-config-0.1.1.2' at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/stdenv/generic/make-derivation.nix:180:11:
cannot coerce a list to a string, at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/development/python-modules/gin-config/default.nix:21:27

```
