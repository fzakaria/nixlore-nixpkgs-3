From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libsysstat: 0.4.0 -> 0.4.1
Date: Sun, 24 Jun 2018 04:33:55 +0000
Message-ID: <42486.c399728306@nixpkgs.nixlore.dev>
In-Reply-To: <42486@nixpkgs.nixlore.dev>
References: <42486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42486#issuecomment-399728306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42486&attempt_id=2b41d8c8-2002-4e05-81ef-bf804cbb39cf)

Attempted: lxqt.libsysstat

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qymnahpdfh4gs5z3q6is650ba54ik0kw-libsysstat-0.4.1
shrinking /nix/store/qymnahpdfh4gs5z3q6is650ba54ik0kw-libsysstat-0.4.1/lib/libsysstat-qt5.so.0.4.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qymnahpdfh4gs5z3q6is650ba54ik0kw-libsysstat-0.4.1/lib
patching script interpreter paths in /nix/store/qymnahpdfh4gs5z3q6is650ba54ik0kw-libsysstat-0.4.1
checking for references to /build in /nix/store/qymnahpdfh4gs5z3q6is650ba54ik0kw-libsysstat-0.4.1...
postPatchMkspecs
/nix/store/qymnahpdfh4gs5z3q6is650ba54ik0kw-libsysstat-0.4.1
```
