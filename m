From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Go cross compilation preparation
Date: Wed, 21 Nov 2018 19:27:02 +0000
Message-ID: <50885.c440782946@nixpkgs.nixlore.dev>
In-Reply-To: <50885@nixpkgs.nixlore.dev>
References: <50885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50885#issuecomment-440782946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50885&attempt_id=4d718dd4-2ca5-438c-91b2-94bb3f7ca3cd)

Attempted: direnv

Partial log (click to expand)
```
cannot build derivation '/nix/store/bqf8j43ky0vcb19xybg3dmn1h11fd4ql-Librpcsvc-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rgm9s1kwcb6ssrqalzls28g1wrp6rwcz-top-osx-10.11.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vr7nc3nv0s1rsm31q9dfvpcifgzm5xq0-system_cmds-osx-10.11.6.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/m1i05ajvq9bb8c2lz667w22p6lakkkx0-top-1003.1-2008.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p6rwnpl3fi06ap5x5rfh0y7j1x5phnlb-sysctl-1003.1-2008.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/as6xgj84yw3sqx6b4ry82p6qnj8sivmr-procps-1003.1-2008.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/y17ib12ql4y6l4n0q89hrs45rwn56ldz-go-1.11.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/9sn3931pwz3ikl5fa9x20c51l9qrfh79-govers-20150109-3b5f175.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g9gzx5x7vjab8lm96iipkig4vs2vc9na-direnv-2.17.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/g9gzx5x7vjab8lm96iipkig4vs2vc9na-direnv-2.17.0.drv' failed
```
