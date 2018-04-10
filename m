From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_librsvg:_2.42.2_=E2=86=92_2.42.3?=
Date: Tue, 10 Apr 2018 14:05:13 +0000
Message-ID: <38680.c380110861@nixpkgs.nixlore.dev>
In-Reply-To: <38680@nixpkgs.nixlore.dev>
References: <38680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38680#issuecomment-380110861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38680&attempt_id=65edfcfe-f5e0-4db6-be6c-da64af2c7ef5)

Attempted: cairo, librsvg

Partial log (click to expand)
```
1 out of 1 hunk ignored -- saving rejects to file src/libstd/sys/windows/thread.rs.rej
patching file src/libstd/sys_common/thread_info.rs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/libstd/sys_common/thread_info.rs.rej
builder for '/nix/store/pp8w3yrbpj32qcvj9il97pjpvf0a2p74-rustc-1.25.0.drv' failed with exit code 1
cannot build derivation '/nix/store/baj4bmcxz0ghjk7f0cizm4s3symcsp2r-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sagqbkgxg2lc17495bk00gj755l0ipm2-librsvg-2.42.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sagqbkgxg2lc17495bk00gj755l0ipm2-librsvg-2.42.3.drv' failed
```
