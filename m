From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ldb:_1.1.27_=E2=86=92_1.1.31?=
Date: Sun, 29 Apr 2018 11:11:50 +0000
Message-ID: <39669.c385243486@nixpkgs.nixlore.dev>
In-Reply-To: <39669@nixpkgs.nixlore.dev>
References: <39669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39669#issuecomment-385243486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39669&attempt_id=1bf02225-bb1a-4207-9683-2ead77b20800)

Attempted: ldb

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cpppmjbr6byqvwwipc9f5zd5xn683296-ldb-1.1.31/bin  /nix/store/cpppmjbr6byqvwwipc9f5zd5xn683296-ldb-1.1.31/lib  /nix/store/cpppmjbr6byqvwwipc9f5zd5xn683296-ldb-1.1.31/modules
patching script interpreter paths in /nix/store/cpppmjbr6byqvwwipc9f5zd5xn683296-ldb-1.1.31
checking for references to /build in /nix/store/cpppmjbr6byqvwwipc9f5zd5xn683296-ldb-1.1.31...
shrinking RPATHs of ELF executables and libraries in /nix/store/g7x06fmq68pbkb5asl5jlf3f2nb4a5jz-ldb-1.1.31-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7x06fmq68pbkb5asl5jlf3f2nb4a5jz-ldb-1.1.31-dev/lib
patching script interpreter paths in /nix/store/g7x06fmq68pbkb5asl5jlf3f2nb4a5jz-ldb-1.1.31-dev
checking for references to /build in /nix/store/g7x06fmq68pbkb5asl5jlf3f2nb4a5jz-ldb-1.1.31-dev...
/nix/store/cpppmjbr6byqvwwipc9f5zd5xn683296-ldb-1.1.31
```
