From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Tue, 27 Nov 2018 17:31:59 +0000
Message-ID: <48519.c442147271@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-442147271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=040bbe6e-ef9f-4947-be69-757d4b638463)

Attempted: fwupd, libxmlb

Partial log (click to expand)
```
Build type: native build
WARNING: Unknown command line options: "auto_features"
This will become a hard error in a future Meson release.

meson.build:1:0: ERROR:  Meson version is 0.46.1 but project requires >=0.47.0.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/yfa1daxgjag8bfi0sb9fv61ajiy49rch-libxmlb-0.1.5.drv' failed with exit code 1
cannot build derivation '/nix/store/ylm8qvaxy2fwm6iy4ygpgbw7mrc1carz-fwupd-1.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yfa1daxgjag8bfi0sb9fv61ajiy49rch-libxmlb-0.1.5.drv', '/nix/store/ylm8qvaxy2fwm6iy4ygpgbw7mrc1carz-fwupd-1.2.1.drv' failed
```
