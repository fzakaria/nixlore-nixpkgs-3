From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_gegl=5F0=5F3:_0.3.26_=E2=86=92_0.3.28?=
Date: Tue, 30 Jan 2018 19:46:40 +0000
Message-ID: <34428.r92696604@nixpkgs.nixlore.dev>
In-Reply-To: <34428@nixpkgs.nixlore.dev>
References: <34428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34428#pullrequestreview-92696604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34428)

Partial log (click to expand)
```
error: while evaluating the attribute ‘doCheck’ of the derivation ‘gegl-0.3.28’ at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘lib.isDarwin’ at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/stdenv/generic/default.nix:131:14:
attribute ‘isDarwin’ missing, at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/development/libraries/gegl/3.0.nix:20:14
```
