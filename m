From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Tue, 27 Nov 2018 16:28:53 +0000
Message-ID: <48519.c442123586@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-442123586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=2262d9d3-7997-4b5a-a0be-99c9e996a153)

Attempted: libxmlb

The following builds were skipped because they don't evaluate on aarch64-linux: fwupd

Partial log (click to expand)
```
Build dir: /build/source/build
Build type: native build
WARNING: Unknown command line options: "auto_features"
This will become a hard error in a future Meson release.

meson.build:1:0: ERROR:  Meson version is 0.46.1 but project requires >=0.47.0.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/4mib19izh87fs8i9yp6iyirbr53brkz4-libxmlb-0.1.5.drv' failed with exit code 1
error: build of '/nix/store/4mib19izh87fs8i9yp6iyirbr53brkz4-libxmlb-0.1.5.drv' failed
```
