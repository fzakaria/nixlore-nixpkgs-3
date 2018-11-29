From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: fix cross compilation
Date: Thu, 29 Nov 2018 10:53:12 +0000
Message-ID: <51204.c442791078@nixpkgs.nixlore.dev>
In-Reply-To: <51204@nixpkgs.nixlore.dev>
References: <51204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51204#issuecomment-442791078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51204&attempt_id=a9a3044f-e137-487e-8222-85d39a00c2a6)

Attempted: pkgsCross.aarch64-multiplatform.f2fs-tools

The following builds were skipped because they don't evaluate on x86_64-darwin: f2fs-tools

Partial log (click to expand)
```
cannot build derivation '/nix/store/qd8lapz3akk28mfy5yb3v1rfdb47gm96-readline-6.3p08-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bimw7hbsw53pl68ckp6jigmdxshh51d8-sqlite-3.25.3-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vp0qyyx6qw6xd5mi8c17a7d7bjqb2zil-swig-3.0.12-aarch64-unknown-linux-gnu.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vv1aifnnxs76f6drc6jwwwj7g124s36c-linux-pam-1.3.0-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/15kwrn1jps6pabhwsgncx51z7lpdxwll-python-2.7.15-aarch64-unknown-linux-gnu.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/9rn03cdb3w9wziw3ixvqyw55bigx6v3j-libselinux-2.7-aarch64-unknown-linux-gnu.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jb0dfrdzwzi5bhvsaylz2szwpv2mck4l-shadow-4.6-aarch64-unknown-linux-gnu.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/d98whwyanzdnfwgzm18s5xn2wsl9vim2-util-linux-2.33-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/yybsk9y9mql97xqvwpqjhjj9i232fn2m-f2fs-tools-1.11.0-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
error: build of '/nix/store/yybsk9y9mql97xqvwpqjhjj9i232fn2m-f2fs-tools-1.11.0-aarch64-unknown-linux-gnu.drv' failed
```
