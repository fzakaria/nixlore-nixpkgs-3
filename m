From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.27.0 -> 0.27.2
Date: Thu, 15 Mar 2018 03:48:05 +0000
Message-ID: <37002.c373251991@nixpkgs.nixlore.dev>
In-Reply-To: <37002@nixpkgs.nixlore.dev>
References: <37002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37002#issuecomment-373251991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37002&attempt_id=9925720d-609e-4695-852a-5f9935ff29f0)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2
shrinking /nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2/bin/.mpv-wrapped
shrinking /nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2/lib/libmpv.so.1.25.0
gzipping man pages under /nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2/lib  /nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2/bin
patching script interpreter paths in /nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2
checking for references to /build in /nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2...
/nix/store/x3sybwyy4j3rlcfzpb97sh86lay7rnzr-mpv-0.27.2
```
