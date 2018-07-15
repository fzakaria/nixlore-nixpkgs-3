From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Sun, 15 Jul 2018 09:39:19 +0000
Message-ID: <43561.c405079216@nixpkgs.nixlore.dev>
In-Reply-To: <43561@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#issuecomment-405079216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43561&attempt_id=d3b5abb9-9574-4b33-ab65-16a13455ea61)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/ksli2gy5754vghw5yxvr9xadyykgmysf-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/94mc2w0f2rckrra8yv9qlks0r0whx3zs-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rwk5ysfscqmvx7vgn63qvxgzchcn2ngq-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hdb410czybrizzhk1bir4didiik0jrk9-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4247sjj27d99farlqj2xn825mdzxxib2-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7wwkil47mci10643vpq0q4vh1bk86b47-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/r8wf4ykc3ayzgsnjmrx1lncqx2h9f6xw-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/50k0av854hw9wmcyp0ydx0f2h4129ib7-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/pl96777bczlhxf6p58qzf3psdyi9r83s-stdenv-darwin.drv': 36 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pl96777bczlhxf6p58qzf3psdyi9r83s-stdenv-darwin.drv' failed
```
