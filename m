From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180402 -> 20180506
Date: Fri, 11 May 2018 15:51:15 +0000
Message-ID: <40364.c388404603@nixpkgs.nixlore.dev>
In-Reply-To: <40364@nixpkgs.nixlore.dev>
References: <40364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40364#issuecomment-388404603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40364&attempt_id=55836bcd-8c03-47b0-a1b0-81ad04c3650b)

Attempted: closurecompiler

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qh5lv1f6c84mvndiivba30y3n3whw82j-closure-compiler-20180506
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qh5lv1f6c84mvndiivba30y3n3whw82j-closure-compiler-20180506/bin
patching script interpreter paths in /nix/store/qh5lv1f6c84mvndiivba30y3n3whw82j-closure-compiler-20180506
checking for references to /build in /nix/store/qh5lv1f6c84mvndiivba30y3n3whw82j-closure-compiler-20180506...
/nix/store/qh5lv1f6c84mvndiivba30y3n3whw82j-closure-compiler-20180506
```
