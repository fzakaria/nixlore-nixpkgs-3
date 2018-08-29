From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 20:54:50 +0000
Message-ID: <45764.c417102527@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417102527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=e848930f-b3be-4e13-bf8c-d8007d9805ec)

Attempted: pango

Partial log (click to expand)
```
shrinking /nix/store/5ap524rqd5s6yjsr7410lj1zwkm2c804-pango-1.42.4/lib/libpangoxft-1.0.so.0.4200.3
shrinking /nix/store/5ap524rqd5s6yjsr7410lj1zwkm2c804-pango-1.42.4/lib/libpango-1.0.so.0.4200.3
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ap524rqd5s6yjsr7410lj1zwkm2c804-pango-1.42.4/lib  /nix/store/5ap524rqd5s6yjsr7410lj1zwkm2c804-pango-1.42.4/libexec
patching script interpreter paths in /nix/store/5ap524rqd5s6yjsr7410lj1zwkm2c804-pango-1.42.4
checking for references to /build in /nix/store/5ap524rqd5s6yjsr7410lj1zwkm2c804-pango-1.42.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/5g4qnrihvjldz2gi81g6haz3k5ldh0fy-pango-1.42.4-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5g4qnrihvjldz2gi81g6haz3k5ldh0fy-pango-1.42.4-devdoc
checking for references to /build in /nix/store/5g4qnrihvjldz2gi81g6haz3k5ldh0fy-pango-1.42.4-devdoc...
```
