From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Tue, 27 Nov 2018 16:32:53 +0000
Message-ID: <48519.c442125097@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-442125097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=9e24ec9e-dec6-492a-b03f-f9fdc204e351)

Attempted: libxmlb

The following builds were skipped because they don't evaluate on x86_64-darwin: fwupd

Partial log (click to expand)
```
Build dir: /private/tmp/nix-build-libxmlb-0.1.5.drv-0/source/build
Build type: native build
WARNING: Unknown command line options: "auto_features"
This will become a hard error in a future Meson release.

meson.build:1:0: ERROR:  Meson version is 0.46.1 but project requires >=0.47.0.

A full log can be found at /private/tmp/nix-build-libxmlb-0.1.5.drv-0/source/build/meson-logs/meson-log.txt
builder for '/nix/store/q5zm9nrss9qplmf3a4wvrryz83w819wv-libxmlb-0.1.5.drv' failed with exit code 1
error: build of '/nix/store/q5zm9nrss9qplmf3a4wvrryz83w819wv-libxmlb-0.1.5.drv' failed
```
