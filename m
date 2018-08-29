From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 21:15:43 +0000
Message-ID: <45764.c417108510@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417108510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=fcbee0cb-12a2-4cef-a1b7-a7b47d8d6a4c)

Attempted: pango

Partial log (click to expand)
```
Source dir: /build/pango-1.42.4
Build dir: /build/pango-1.42.4/build
Build type: native build

meson.build:1:0: ERROR:  The value of the 'bindir' option is '/nix/store/34cdgn8r8wn0zzdj78rqrizn078y4p0m-pango-1.42.4-bin/bin' which must be a subdir of the prefix '/nix/store/vc0lb174d30gyiz8n45z53p08acspsr1-pango-1.42.4'.
Note that if you pass a relative path, it is assumed to be a subdir of prefix.

A full log can be found at /build/pango-1.42.4/build/meson-logs/meson-log.txt
builder for '/nix/store/ww6ij8g0zrhx17v2rk7k0i6815gya9fp-pango-1.42.4.drv' failed with exit code 1
error: build of '/nix/store/ww6ij8g0zrhx17v2rk7k0i6815gya9fp-pango-1.42.4.drv' failed
```
