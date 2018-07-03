From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] Attempt to fix ARG_MAX issue in Haskell
Date: Tue, 03 Jul 2018 19:51:11 +0000
Message-ID: <42928.c402273415@nixpkgs.nixlore.dev>
In-Reply-To: <42928@nixpkgs.nixlore.dev>
References: <42928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42928#issuecomment-402273415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42928&attempt_id=18c395a7-86b4-442c-be69-0bdf8f779cbb)

Attempted: haskellPackages.stack

Partial log (click to expand)
```
cannot build derivation '/nix/store/gxdnk89nrq5638kgmm4k9l2d43vsgbb0-hpack-0.28.2.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/0r77h5mdy5h6qb1ph7isjnbdp43gri2n-http-conduit-2.3.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/f2s011ghw4qprcliy365fmkghykqyaa1-monad-logger-0.3.28.5.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/cv0c2hqfdr8lawrxip7mzcxyimzlx795-mustache-2.3.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/2wp0p8m5ch9abn2f1n027n3zic9xzf6w-project-template-0.2.0.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/q8x9hqfhn6gp32v3hgiawjd53f4zah4s-persistent-2.8.2.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/djh3lq6jr9z8wwxyxxl9sw7b62jz1517-persistent-template-2.5.4.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/1j1h54pqhbgj5pq8ss7i23vh28ffbh1h-persistent-sqlite-2.8.1.2.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/v64ln0d9y9vam4l8wm222pmhxwc1rzvx-stack-1.7.1.drv': 73 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/v64ln0d9y9vam4l8wm222pmhxwc1rzvx-stack-1.7.1.drv' failed
```
