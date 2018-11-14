From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 02:21:44 +0000
Message-ID: <50293.c438513408@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438513408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=edb8d53c-6af9-4d76-abef-41612d098331)

Attempted: scons, wafHook, wxmupen64plus

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
************************************ Building core library
make: Entering directory '/build/mupen64plus-bundle-src-2.5/source/mupen64plus-core/projects/unix'
Makefile:127: *** CPU type "aarch64" not supported.  Please file bug report at 'http://code.google.com/p/mupen64plus/issues'.  Stop.
make: Leaving directory '/build/mupen64plus-bundle-src-2.5/source/mupen64plus-core/projects/unix'
builder for '/nix/store/2q1q0d60qw0iv5lpk33mwkiapgidhzyh-mupen64plus-2.5.drv' failed with exit code 2
cannot build derivation '/nix/store/dxpdqsq795anzqkab8cip82w61d79ipd-wxmupen64plus-0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dxpdqsq795anzqkab8cip82w61d79ipd-wxmupen64plus-0.3.drv' failed
```
