From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 05:34:44 +0000
Message-ID: <43833.c406944195@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-406944195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43833&attempt_id=70865578-5068-45e0-a4ba-8690b7d47bc3)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/ni83b6cmsyd6p13nbmq0gxijp3fc9wzs-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ns85xn8mx66z3slcbbxq97vihz5hm1zr-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rjycaixk9pcjd2haghj508yr8ca1jkc5-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/waww3yk46xd2qma34mln4cg5s4a3ysav-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mkgqq0234l3gginf6kxjhj2wxvr7daf0-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/h6pcgn0js45gz9byxzigb46vv63y3c3c-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/p9kwnk8gm5jvb5nq7sdp2r8mwb357qm9-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/x8zliyj886gvni0ki1irzgp0i9jck6l9-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/sq604mwlxjfn748d0amd345ri3l760y3-stdenv-darwin.drv': 36 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sq604mwlxjfn748d0amd345ri3l760y3-stdenv-darwin.drv' failed
```
