From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2
Date: Fri, 16 Nov 2018 07:05:44 +0000
Message-ID: <50444.c439301803@nixpkgs.nixlore.dev>
In-Reply-To: <50444@nixpkgs.nixlore.dev>
References: <50444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50444#issuecomment-439301803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50444&attempt_id=42fa00cc-2de6-4423-b800-4bcefc999948)

Attempted: gdb

Partial log (click to expand)
```
cannot build derivation '/nix/store/z412hn5xw2mgx4bqfxmbyprbpfvll3y5-libtool-2.4.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/16is7wic839z0x7l32ngi23mvadgszlv-hook.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/b5jqjaxd1s939vv8bhxsyl4zrxnkm8yy-flex-2.6.4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/85hm02vy6lmll4qjn5vlzfmjmmmddl9z-bootstrap_cmds-dev-tools-7.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nzs3hh592vcf22pn66lzxi8kkkvnh6b7-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/7i9r5m9b470njypa097f6hkgp7ann67b-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kd0dgkzl8apiyxgsg591p01wlxys2r4y-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/33sd35pk35alb1r654g8vmvqg137s8yv-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/kbv86k98cn70zgmcm16pbspafcsn0ap4-gdb-8.2.drv': 9 dependencies couldn't be built
error: build of '/nix/store/kbv86k98cn70zgmcm16pbspafcsn0ap4-gdb-8.2.drv' failed
```
