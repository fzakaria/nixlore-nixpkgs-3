From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: simplify a bit using shadowing
Date: Mon, 06 Aug 2018 12:43:20 +0000
Message-ID: <44517.c410695012@nixpkgs.nixlore.dev>
In-Reply-To: <44517@nixpkgs.nixlore.dev>
References: <44517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44517#issuecomment-410695012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44517&attempt_id=a51e0ed4-0d94-42b4-98a8-2a9b01fa1233)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/k1ggxx7idk0q2k6inpv064sb64csifdd-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6nxca4dy81ga195n2y7wk34hmxj2q6hh-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hpn0hkr3jx763l3l3as1ndgy3v45whzk-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f9c2bqj0wz3d9aafxcd9sy5y64xjw6xz-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/557qq6ph2v6n69n6rm44pd23z1wk0ij8-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jcxl784q293ij973fd8fa9a1a0s5357f-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2mql4y2200q97qnsa2kdj4dzplvq91ld-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7qvyyqs3zdn27nypnr6arnz6azwqcf2b-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2mfjnnf4s5mv5fhcd3hcj0ya3dhpimkf-stdenv-linux.drv': 24 dependencies couldn't be built
error: build of '/nix/store/2mfjnnf4s5mv5fhcd3hcj0ya3dhpimkf-stdenv-linux.drv' failed
```
