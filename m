From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 21:15:17 +0000
Message-ID: <45764.c417108362@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417108362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=b1ecb3ac-725b-4de1-9be4-b73c5b95fe95)

Attempted: pango

Partial log (click to expand)
```
Source dir: /build/pango-1.42.4
Build dir: /build/pango-1.42.4/build
Build type: native build

meson.build:1:0: ERROR:  The value of the 'bindir' option is '/nix/store/8fbxdlp4nvj7mkfnzf1xbgb8acq81nsi-pango-1.42.4-bin/bin' which must be a subdir of the prefix '/nix/store/hlax6jr4ksw90b7zx9q1fnfkgka233xz-pango-1.42.4'.
Note that if you pass a relative path, it is assumed to be a subdir of prefix.

A full log can be found at /build/pango-1.42.4/build/meson-logs/meson-log.txt
builder for '/nix/store/fjyhvhynzsv24nfrkaan9swk13ddapfr-pango-1.42.4.drv' failed with exit code 1
error: build of '/nix/store/fjyhvhynzsv24nfrkaan9swk13ddapfr-pango-1.42.4.drv' failed
```
