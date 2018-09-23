From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve ELF detection for isELF
Date: Sun, 23 Sep 2018 22:40:15 +0000
Message-ID: <47244.c423853441@nixpkgs.nixlore.dev>
In-Reply-To: <47244@nixpkgs.nixlore.dev>
References: <47244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47244#issuecomment-423853441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47244&attempt_id=9e22e3f0-3b7f-4f7e-aef5-9c7a638bb08d)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/xd5n57bxa6khir03va9ipzhfs7n1ncck-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0fp35dlr22x4mz5jqv0cmvc4lkqirw5l-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wygm0zrn6sipr74q3lsyvr3zns2agwiz-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8x2jykagkwrd2gn8325v37cwaj4x051f-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3cwq0b1cfsvnkp9mrqjwgids6idn0xh9-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8mcwsnd6mxqsf8f7pjnkkpz78d31sfv4-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ps9xrb7x7g36rdkrg4qc4n06qskq2ai1-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0ywy02v8f14411kg930akhzlgsyf2cc6-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xwr8shlzib8lgm0mliilxcmigr3g17zs-stdenv-linux.drv': 25 dependencies couldn't be built
error: build of '/nix/store/xwr8shlzib8lgm0mliilxcmigr3g17zs-stdenv-linux.drv' failed
```
