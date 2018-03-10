From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.6 -> 2.7
Date: Sat, 10 Mar 2018 02:26:45 +0000
Message-ID: <36721.c371995307@nixpkgs.nixlore.dev>
In-Reply-To: <36721@nixpkgs.nixlore.dev>
References: <36721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36721#issuecomment-371995307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36721&attempt_id=fde85b9c-50da-4cf1-8f94-fd4589b0ca79)

Partial log (click to expand)
```
-- Installing: /nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7/bin/x265
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7
shrinking /nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7/lib/libx265.so.151
shrinking /nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7/bin/x265
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7/lib  /nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7/bin
patching script interpreter paths in /nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7
checking for references to /build in /nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7...
/nix/store/55ya7ybd3v04zyss7zc2dib0bk6xacxw-x265-2.7
```
