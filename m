From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ldb:_1.1.27_=E2=86=92_1.1.31?=
Date: Sun, 29 Apr 2018 10:31:51 +0000
Message-ID: <39669.c385241531@nixpkgs.nixlore.dev>
In-Reply-To: <39669@nixpkgs.nixlore.dev>
References: <39669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39669#issuecomment-385241531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39669&attempt_id=211b6c29-bb2d-4916-b605-bb4090cd0508)

Attempted: ldb

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iflhzgfk2as5azpbdqcywjdj5wyjhpja-ldb-1.1.31/bin  /nix/store/iflhzgfk2as5azpbdqcywjdj5wyjhpja-ldb-1.1.31/lib  /nix/store/iflhzgfk2as5azpbdqcywjdj5wyjhpja-ldb-1.1.31/modules
patching script interpreter paths in /nix/store/iflhzgfk2as5azpbdqcywjdj5wyjhpja-ldb-1.1.31
checking for references to /build in /nix/store/iflhzgfk2as5azpbdqcywjdj5wyjhpja-ldb-1.1.31...
shrinking RPATHs of ELF executables and libraries in /nix/store/hkwsh8xb6hdszwbfc32lx7bnj1ry8ngx-ldb-1.1.31-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkwsh8xb6hdszwbfc32lx7bnj1ry8ngx-ldb-1.1.31-dev/lib
patching script interpreter paths in /nix/store/hkwsh8xb6hdszwbfc32lx7bnj1ry8ngx-ldb-1.1.31-dev
checking for references to /build in /nix/store/hkwsh8xb6hdszwbfc32lx7bnj1ry8ngx-ldb-1.1.31-dev...
/nix/store/iflhzgfk2as5azpbdqcywjdj5wyjhpja-ldb-1.1.31
```
