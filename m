From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdynd: fix build w/gcc7
Date: Tue, 13 Mar 2018 21:48:58 +0000
Message-ID: <36935.c372830297@nixpkgs.nixlore.dev>
In-Reply-To: <36935@nixpkgs.nixlore.dev>
References: <36935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36935#issuecomment-372830297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36935&attempt_id=7f828bfe-2297-466b-974d-44a37b9610b6)

Attempted: libdynd

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfd0fd7p1xnb370wnzdsz53gh8zds19n-libdynd-0.7.2/lib  /nix/store/hfd0fd7p1xnb370wnzdsz53gh8zds19n-libdynd-0.7.2/bin
patching script interpreter paths in /nix/store/hfd0fd7p1xnb370wnzdsz53gh8zds19n-libdynd-0.7.2
/nix/store/hfd0fd7p1xnb370wnzdsz53gh8zds19n-libdynd-0.7.2/bin/libdynd-config: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/hfd0fd7p1xnb370wnzdsz53gh8zds19n-libdynd-0.7.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/3kd99ibi869zm2a096x25111l04hmcgq-libdynd-0.7.2-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/3kd99ibi869zm2a096x25111l04hmcgq-libdynd-0.7.2-dev
checking for references to /build in /nix/store/3kd99ibi869zm2a096x25111l04hmcgq-libdynd-0.7.2-dev...
/nix/store/hfd0fd7p1xnb370wnzdsz53gh8zds19n-libdynd-0.7.2
```
