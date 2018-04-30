From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzma: 5.2.3 -> 5.2.4
Date: Mon, 30 Apr 2018 16:04:36 +0000
Message-ID: <39718.c385445328@nixpkgs.nixlore.dev>
In-Reply-To: <39718@nixpkgs.nixlore.dev>
References: <39718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39718#issuecomment-385445328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39718&attempt_id=6efd8efc-b831-496c-b38b-fb44568ff9f5)

Attempted: lzma

Partial log (click to expand)
```
cannot build derivation '/nix/store/xjzqxc58lsz0m69plwg8475wv39cmli5-gnugrep-3.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g6y45ll6f23wgzy1z04bfa16mg42566g-libc++-5.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lradpdmmdydkl2mxcrvs2yvjhrq8gsw6-adv_cmds-osx-10.5.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/85ia05j8g39bqargz2v8fli90j3sd86m-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/kxsy8l66ly4yx61j52xd6gz1j5hyl10d-bash-4.4-p19.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vfzn6hy9l1lh5sa6n90mj4qhwws1s71h-bootstrap-stage3-binutils-wrapper.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0xn51kxnr9q2983wrjkk47a9l5g7l0wr-bootstrap-stage3-clang-wrapper.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/y8ma790lvp8cwwklfdb0mar006b34bi4-bootstrap-stage3-stdenv-darwin.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5271x1l1qgxan0babccx39hwaba1hgim-xz-5.2.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/5271x1l1qgxan0babccx39hwaba1hgim-xz-5.2.4.drv' failed
```
