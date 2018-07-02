From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 8.29 -> 8.30
Date: Mon, 02 Jul 2018 19:15:54 +0000
Message-ID: <42880.c401906097@nixpkgs.nixlore.dev>
In-Reply-To: <42880@nixpkgs.nixlore.dev>
References: <42880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42880#issuecomment-401906097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42880&attempt_id=5b3353bf-f918-40bc-932f-5776a4a7d55a)

Attempted: coreutils

Partial log (click to expand)
```
cannot build derivation '/nix/store/m01an5vj3x47bhhz01fbw9dhxvw8gihf-adv_cmds-osx-10.5.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r2a57gw2h555rqgnj2m1b8zd31sgp83s-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/w4pic5lqay2pch4bgcbj549aqvb9nhqw-bash-4.4-p23.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6nyr88ky36jgdbj42s4g4xrwwh060qq4-bootstrap-stage3-binutils-wrapper.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9fqpfvd5gc656wdngv2j7kxfahxll5n4-bootstrap-stage3-clang-wrapper.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/l1p27sjncm33jczmii8spvdnxb9pafq8-bootstrap-stage3-stdenv-darwin.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/w9pjfclzfb24lk9bzqa5vcyaay439p63-gmp-6.1.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pxzfpqm16bkk8cz1rcr3v2ic7hxs6icb-xz-5.2.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5kg9h28zysiscdz4fbnld6b97j9s3d7d-coreutils-8.30.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5kg9h28zysiscdz4fbnld6b97j9s3d7d-coreutils-8.30.drv' failed
```
