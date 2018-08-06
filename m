From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: simplify a bit using shadowing
Date: Mon, 06 Aug 2018 13:41:45 +0000
Message-ID: <44517.c410711879@nixpkgs.nixlore.dev>
In-Reply-To: <44517@nixpkgs.nixlore.dev>
References: <44517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44517#issuecomment-410711879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44517&attempt_id=99644d93-cce6-409a-b2c8-aa0075f77f82)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/458g3kn6gpa44nxzrxij3zr00dni8wy4-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7n7n02w5jsiqy9xqw3z051kiahcqy5k1-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qqfxj7pq5zp62i68dwmga1fx0kcj25nw-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jjp6gs7bhnzih0krsj7ipqlbrdyldyg0-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lmr4kfrzp45s23sj7y4vac30di5y294c-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r0zvbksx6ggbd446gjmxrrsx1x04kzq5-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mf9rdg587a9i3wy8z3jqgqwsmqff0w2p-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dhavygq8yhfs37ilis8641g3nbs5wdlm-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/r727rb5g76xzmprli54srrhklxbpyr0x-stdenv-linux.drv': 26 dependencies couldn't be built
error: build of '/nix/store/r727rb5g76xzmprli54srrhklxbpyr0x-stdenv-linux.drv' failed
```
