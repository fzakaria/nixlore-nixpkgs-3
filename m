From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdigidoc: 3.10.1.1212 -> 3.10.4, libdigidocpp: 3.13.3.1365 -> 3.13.6, remove qdigidoc
Date: Thu, 21 Jun 2018 09:30:24 +0000
Message-ID: <42321.c399038328@nixpkgs.nixlore.dev>
In-Reply-To: <42321@nixpkgs.nixlore.dev>
References: <42321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42321#issuecomment-399038328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42321&attempt_id=2ad61c4e-8678-471d-b90c-d1827a5eea77)

Attempted: libdigidocpp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6
shrinking /nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6/bin/digidoc-tool
shrinking /nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6/lib/libdigidocpp.so.3.13.6
gzipping man pages under /nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6/lib  /nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6/bin
patching script interpreter paths in /nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6
checking for references to /build in /nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6...
/nix/store/y5czb86w4qi7v22habbi0fcqzb3f8pv1-libdigidocpp-3.13.6
```
