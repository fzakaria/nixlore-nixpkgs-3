From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 21:15:32 +0000
Message-ID: <45764.c417108447@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417108447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=99823201-1edd-4959-bf71-d0566f659689)

Attempted: pango

Partial log (click to expand)
```
Source dir: /private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4
Build dir: /private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build
Build type: native build

meson.build:1:0: ERROR:  The value of the 'bindir' option is '/nix/store/izvnp8w30ikpq9bdzcdv6qqb4fjmvnbr-pango-1.42.4-bin/bin' which must be a subdir of the prefix '/nix/store/w4pigvy86v3lmmmjfn6ql9lyx75bj2xs-pango-1.42.4'.
Note that if you pass a relative path, it is assumed to be a subdir of prefix.

A full log can be found at /private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build/meson-logs/meson-log.txt
builder for '/nix/store/9yf5jx81w6nw9jrfgsih9bqcj2vm4gzf-pango-1.42.4.drv' failed with exit code 1
error: build of '/nix/store/9yf5jx81w6nw9jrfgsih9bqcj2vm4gzf-pango-1.42.4.drv' failed
```
