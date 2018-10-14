From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Sun, 14 Oct 2018 23:04:36 +0000
Message-ID: <48438.c429671026@nixpkgs.nixlore.dev>
In-Reply-To: <48438@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#issuecomment-429671026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48438&attempt_id=ff3925aa-5ac9-4e23-92e9-37e428917826)

Attempted: geoclue2

Partial log (click to expand)
```
Build dir: /build/source/build
Build type: native build
WARNING: Unknown command line options: "auto_features"
This will become a hard error in a future Meson release.

meson.build:1:0: ERROR:  Meson version is 0.46.1 but project requires >= 0.47.2.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/fx8g8z8zf2nryad3ba7bkdwlywga7pc9-geoclue-2.5.0.drv' failed with exit code 1
error: build of '/nix/store/fx8g8z8zf2nryad3ba7bkdwlywga7pc9-geoclue-2.5.0.drv' failed
```
