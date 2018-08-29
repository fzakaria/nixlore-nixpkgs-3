From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 20:03:07 +0000
Message-ID: <45764.c417086612@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417086612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=e73b7a37-c2c3-436d-8e7d-73407d6d6fcc)

Attempted: pango

Partial log (click to expand)
```
-i=3, index=33, chars=15, level=0, gravity=south, flags=2, font=OMITTED, script=common, language=c, 'mergency brake!'
+i=3, index=23, chars=25, level=0, gravity=south, flags=2, font=OMITTED, script=common, language=c, 'utomatic emergency brake!'
   [0 2147483647] fallback 0
   [22 41] foreground #00000000ffff
   [22 41] underline 1
-------

Full log written to /build/pango-1.42.4/build/meson-logs/testlog.txt
builder for '/nix/store/zhawv7d3fj7852f69782nchf96l5g56y-pango-1.42.4.drv' failed with exit code 1
error: build of '/nix/store/zhawv7d3fj7852f69782nchf96l5g56y-pango-1.42.4.drv' failed
```
