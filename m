From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 21:55:43 +0000
Message-ID: <45764.c417119390@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417119390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=1a13b7c6-3052-4248-bd1d-0c00996855c7)

Attempted: pango

Partial log (click to expand)
```
shrinking /nix/store/m7pb3bv6mizfhn4pi91h0zx1h82gfz31-pango-1.42.4/lib/libpangoxft-1.0.so.0.4200.4
shrinking /nix/store/m7pb3bv6mizfhn4pi91h0zx1h82gfz31-pango-1.42.4/lib/libpangocairo-1.0.so.0.4200.4
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m7pb3bv6mizfhn4pi91h0zx1h82gfz31-pango-1.42.4/lib
patching script interpreter paths in /nix/store/m7pb3bv6mizfhn4pi91h0zx1h82gfz31-pango-1.42.4
checking for references to /build in /nix/store/m7pb3bv6mizfhn4pi91h0zx1h82gfz31-pango-1.42.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/954y4832l28av2mmwyy91nffcgb8lfg7-pango-1.42.4-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/954y4832l28av2mmwyy91nffcgb8lfg7-pango-1.42.4-devdoc
checking for references to /build in /nix/store/954y4832l28av2mmwyy91nffcgb8lfg7-pango-1.42.4-devdoc...
```
