From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuuid: use OSSP uuid
Date: Tue, 27 Mar 2018 18:41:39 +0000
Message-ID: <37925.c376631842@nixpkgs.nixlore.dev>
In-Reply-To: <37925@nixpkgs.nixlore.dev>
References: <37925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37925#issuecomment-376631842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37925&attempt_id=40fe9718-74ce-469c-a571-5511938b61b7)

Attempted: libuuid

Partial log (click to expand)
```
cannot build derivation '/nix/store/gsrlz0k04gfg4z6mv1lcxg00igmbxw17-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ri2hrps6xvj6hwys3ibdk56zbws3cjhf-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vm35gzhs5m6qy3wlghhxnvgi60yvhplf-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/c9q0xfzm4hhmzfi8n1wn77qwfmjy3p3a-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nxrpi1wd1mpgmddhpm3paxglbmislaix-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/mmnq8jazdrgnq0m05phiccd0pfmbjiqy-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g05cvhcyx2xhrvp4ac3l1xppngzcfp25-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qq81kajp923d2x3gz43fll8cfvbibfx5-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/xrw9zj3jk750r200abn7f61aj2997zmc-libossp-uuid-1.6.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xrw9zj3jk750r200abn7f61aj2997zmc-libossp-uuid-1.6.2.drv' failed
```
