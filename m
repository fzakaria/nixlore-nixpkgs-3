From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Wed, 11 Apr 2018 08:14:42 +0000
Message-ID: <38732.c380367304@nixpkgs.nixlore.dev>
In-Reply-To: <38732@nixpkgs.nixlore.dev>
References: <38732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38732#issuecomment-380367304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38732&attempt_id=eebc9300-03a9-4806-947e-1a60eabb2c90)

Attempted: gdbm

Partial log (click to expand)
```
cannot build derivation '/nix/store/01mk5yp647k6myprl21rfqjacphi295l-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3k7icyqcani0vq55w5xx5gkiq8axgdm7-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f066wj6zi3d5s3sk8s0r9087xhxci8r8-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1iisy4jm1jwy35df0cfr3whh8jzxdyda-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/58w0dwqi09mx1cpd2mwhradcj48hbxrg-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/d988bz18k3cx2551cj0997081ad1ww0k-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/qdg8m24x2qah463zfr3iih2nlb7axr18-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/zb4f4v61f3gy3d68v6cwkix96pq8csb9-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/5gp1vrgg76w9y8xy1l50pdvhjkmpckzi-gdbm-1.14.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5gp1vrgg76w9y8xy1l50pdvhjkmpckzi-gdbm-1.14.1.drv' failed
```
