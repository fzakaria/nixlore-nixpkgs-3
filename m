From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 03:13:53 +0000
Message-ID: <34916.c365138125@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365138125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34916&attempt_id=71d09517-0f72-4615-b6d8-19fa3079e6bd)

Partial log (click to expand)
```
cannot build derivation '/nix/store/7ddspi80c2nnkb2968k53q3bak9qc5xz-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dhgdmgjq2sjp5rv3gbvdrn23cvx2d1pg-cctools-port-895.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/g8q65162skaa4fn7f6psjq02rcfs8yf7-cctools-binutils-darwin.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5k40zihf6flqn2d9ijs40qhdsass4k64-cctools-binutils-darwin-wrapper.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/b0779abx444kg1c7gn1hx3a73qv1v0r9-bash-4.4-p12.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j0kfm0fn3m1m0x29ki8bb5f94gwalw10-binutils-wrapper-9.9.9.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ikplcsjj8f83zr9ia10i8rd9xk17cl1g-clang-wrapper-9.9.9.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/yasrkayxfwwz426g545k1vhbqzp0jffk-stdenv-darwin-boot-3.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/jwb5j3yxh0iwwnlg2hlyrs1bnh761dnx-xz-5.2.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/jwb5j3yxh0iwwnlg2hlyrs1bnh761dnx-xz-5.2.3.drv' failed
```
