From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 13:39:36 +0000
Message-ID: <50835.c440276595@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440276595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=ff61127e-c5c1-4745-a22b-26c28896df1e)

Attempted: pkgsCross.aarch64-multiplatform.direnv

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
output '/nix/store/4g7ar1a1aa3k9n62pa5k5giy7k6qrn0j-go-1.11-aarch64-unknown-linux-gnu' is not allowed to refer to the following paths:
 /nix/store/1dzsd6drn31dgp3hk74x2h87j6jdj55b-perl-5.28.0
cannot build derivation '/nix/store/fvxgijl3f03x8803s1wmkrm1x7fj7c2n-govers-20150109-3b5f175-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wzz8x17iqcydp1p29fanrkyq8nvl41lp-direnv-2.17.0-aarch64-unknown-linux-gnu.drv': 2 dependencies couldn't be built
error: build of '/nix/store/wzz8x17iqcydp1p29fanrkyq8nvl41lp-direnv-2.17.0-aarch64-unknown-linux-gnu.drv' failed
```
