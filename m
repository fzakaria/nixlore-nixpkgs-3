From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_librsvg:_2.42.2_=E2=86=92_2.42.3?=
Date: Tue, 10 Apr 2018 14:05:09 +0000
Message-ID: <38680.c380110837@nixpkgs.nixlore.dev>
In-Reply-To: <38680@nixpkgs.nixlore.dev>
References: <38680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38680#issuecomment-380110837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38680&attempt_id=7547e781-0abc-4bc0-a66b-8065382a5318)

Attempted: cairo, librsvg

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/zsslvhg2kmq2wdmibm2ph476rsypzjqq-vala-0.38.4/lib  /nix/store/zsslvhg2kmq2wdmibm2ph476rsypzjqq-vala-0.38.4/bin
patching script interpreter paths in /nix/store/zsslvhg2kmq2wdmibm2ph476rsypzjqq-vala-0.38.4
/nix/store/zsslvhg2kmq2wdmibm2ph476rsypzjqq-vala-0.38.4/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zsslvhg2kmq2wdmibm2ph476rsypzjqq-vala-0.38.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/w77g8xrkim2r3kxdri4jzvy9dz3kk33v-vala-0.38.4-devdoc
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w77g8xrkim2r3kxdri4jzvy9dz3kk33v-vala-0.38.4-devdoc
checking for references to /build in /nix/store/w77g8xrkim2r3kxdri4jzvy9dz3kk33v-vala-0.38.4-devdoc...
cannot build derivation '/nix/store/sagqbkgxg2lc17495bk00gj755l0ipm2-librsvg-2.42.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sagqbkgxg2lc17495bk00gj755l0ipm2-librsvg-2.42.3.drv' failed
```
