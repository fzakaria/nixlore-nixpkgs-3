From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2018_U4 -> 2018_U5
Date: Sat, 23 Jun 2018 17:38:46 +0000
Message-ID: <42447.c399696029@nixpkgs.nixlore.dev>
In-Reply-To: <42447@nixpkgs.nixlore.dev>
References: <42447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42447#issuecomment-399696029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42447&attempt_id=1846cb21-a2c8-4f41-83a7-7f9854c5d0a6)

Attempted: tbb

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jcsn6p14w830xjfqi45gafwsm89dmm4y-tbb-2018_U5
shrinking /nix/store/jcsn6p14w830xjfqi45gafwsm89dmm4y-tbb-2018_U5/lib/libtbbmalloc_proxy.so.2
shrinking /nix/store/jcsn6p14w830xjfqi45gafwsm89dmm4y-tbb-2018_U5/lib/libtbbmalloc.so.2
shrinking /nix/store/jcsn6p14w830xjfqi45gafwsm89dmm4y-tbb-2018_U5/lib/libtbb.so.2
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcsn6p14w830xjfqi45gafwsm89dmm4y-tbb-2018_U5/lib
patching script interpreter paths in /nix/store/jcsn6p14w830xjfqi45gafwsm89dmm4y-tbb-2018_U5
checking for references to /build in /nix/store/jcsn6p14w830xjfqi45gafwsm89dmm4y-tbb-2018_U5...
/nix/store/jcsn6p14w830xjfqi45gafwsm89dmm4y-tbb-2018_U5
```
