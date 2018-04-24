From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfsidmap: add missing include, fix w/musl
Date: Tue, 24 Apr 2018 22:19:20 +0000
Message-ID: <39443.c384098115@nixpkgs.nixlore.dev>
In-Reply-To: <39443@nixpkgs.nixlore.dev>
References: <39443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39443#issuecomment-384098115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39443&attempt_id=d7ef979e-227b-4f40-9ac8-a58c4dc727f4)

Attempted: libnfsidmap

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25
shrinking /nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25/lib/libnfsidmap/static.so
shrinking /nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25/lib/libnfsidmap/nsswitch.so
shrinking /nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25/lib/libnfsidmap.so.0.3.0
gzipping man pages under /nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25/lib
patching script interpreter paths in /nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25
checking for references to /build in /nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25...
/nix/store/5ppwjac51x2sh0cfdd9r9jqmjk7wyb3x-libnfsidmap-0.25
```
