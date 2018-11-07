From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 19:34:11 +0000
Message-ID: <49776.c436749766@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436749766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=162eb8de-2513-4247-91a6-eb6f1b6adb2a)

Attempted: scs, gmsh, csdp, scalapack

The following builds were skipped because they don't evaluate on x86_64-darwin: magma, mxnet

Partial log (click to expand)
```
         91 - xssyevr (Failed)
         92 - xdsyevr (Failed)
         93 - xcheevr (Failed)
         94 - xzheevr (Failed)
         95 - xshseqr (Failed)
         96 - xdhseqr (Failed)
Errors while running CTest
make: *** [Makefile:130: test] Error 8
builder for '/nix/store/8yj4dl5z3f506q37zbqifyjqscqdp89j-scalapack-2.0.2.drv' failed with exit code 2
error: build of '/nix/store/099w05ms0hg2yiwwai676f9vyh8224dk-gmsh-4.0.2.drv', '/nix/store/8yj4dl5z3f506q37zbqifyjqscqdp89j-scalapack-2.0.2.drv' failed
```
