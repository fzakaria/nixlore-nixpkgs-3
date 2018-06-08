From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: 2.6.3 -> 2.7
Date: Fri, 08 Jun 2018 15:39:36 +0000
Message-ID: <41701.c395800784@nixpkgs.nixlore.dev>
In-Reply-To: <41701@nixpkgs.nixlore.dev>
References: <41701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41701#issuecomment-395800784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41701&attempt_id=ffc54bf9-adf3-4bea-8c92-6a158d6a711d)

Attempted: gperftools

Partial log (click to expand)
```
shrinking /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7/lib/libtcmalloc.so.4.5.3
shrinking /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7/lib/libtcmalloc_debug.so.4.5.3
shrinking /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7/lib/libprofiler.so.0.4.18
shrinking /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7/lib/libtcmalloc_and_profiler.so.4.5.3
gzipping man pages under /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7/lib  /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7/bin
patching script interpreter paths in /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7
checking for references to /build in /nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7...
/nix/store/8y8rcib0axcnrrq1xvg9yn3vn3i2a323-gperftools-2.7
```
