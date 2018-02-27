From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmaxminddb: 1.2.0 -> 1.3.2
Date: Tue, 27 Feb 2018 05:44:32 +0000
Message-ID: <35784.c368754679@nixpkgs.nixlore.dev>
In-Reply-To: <35784@nixpkgs.nixlore.dev>
References: <35784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35784#issuecomment-368754679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35784&attempt_id=88be747d-bdf7-4f0f-b0ee-036ddb205005)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2
shrinking /nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2/bin/mmdblookup
shrinking /nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2/lib/libmaxminddb.so.0.0.7
gzipping man pages under /nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2/lib  /nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2/bin
patching script interpreter paths in /nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2
checking for references to /build in /nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2...
/nix/store/fghymc0nyi32mcplxqyp9rkf5q7id8c5-libmaxminddb-1.3.2
```
