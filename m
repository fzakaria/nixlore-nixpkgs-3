From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Fix static build.
Date: Sat, 14 Jul 2018 13:34:42 +0000
Message-ID: <43524.c405024147@nixpkgs.nixlore.dev>
In-Reply-To: <43524@nixpkgs.nixlore.dev>
References: <43524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43524#issuecomment-405024147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43524&attempt_id=20d296ea-a2c1-4d43-83da-08ce9d1e93e5)

Attempted: ncurses

Partial log (click to expand)
```
cannot build derivation '/nix/store/08cnzjx8p8i1yz6z4l210n2v3bxghsdq-libc++-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/r2rq60gzxg6hqpf7n8m4v8wprm58baqq-adv_cmds-osx-10.5.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5sxr4q9p4ygbccpfng35y522q7yvkdhz-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/cbxdpbf1sq873c0q22fs0ii3r6mxm5kx-bash-4.4-p23.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/v6j8l0qv997pbicl6lic9b28fgck7din-bootstrap-stage3-binutils-wrapper.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gw91c80qivmrw2lb7dhqgwlwcc2hxp6f-bootstrap-stage3-clang-wrapper.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/sr5996m8zfk8r1g5bni0357k058yvy59-bootstrap-stage3-stdenv-darwin.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/l4nyzjkfg9dvam65q0nh8xznxhjbpn22-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/z8ddkkccfj2lkrbkq7pai9ckppmim6rg-ncurses-6.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z8ddkkccfj2lkrbkq7pai9ckppmim6rg-ncurses-6.1.drv' failed
```
