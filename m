From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 21:57:08 +0000
Message-ID: <45764.c417119748@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417119748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=3379261c-b0cb-423b-91d8-f839bdc4759c)

Attempted: pango

Partial log (click to expand)
```
shrinking /nix/store/fpignlm7cxnqnx52vzvlfbvmdwx16nn0-pango-1.42.4/lib/libpango-1.0.so.0.4200.4
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fpignlm7cxnqnx52vzvlfbvmdwx16nn0-pango-1.42.4/lib
patching script interpreter paths in /nix/store/fpignlm7cxnqnx52vzvlfbvmdwx16nn0-pango-1.42.4
checking for references to /build in /nix/store/fpignlm7cxnqnx52vzvlfbvmdwx16nn0-pango-1.42.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/j5d33jdzpf8hxi4nw53b0zzzw10qg9c1-pango-1.42.4-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j5d33jdzpf8hxi4nw53b0zzzw10qg9c1-pango-1.42.4-devdoc
checking for references to /build in /nix/store/j5d33jdzpf8hxi4nw53b0zzzw10qg9c1-pango-1.42.4-devdoc...
/nix/store/4sp8l9awjvb766l0dg6xrvhhcqacc4a1-pango-1.42.4-bin
```
