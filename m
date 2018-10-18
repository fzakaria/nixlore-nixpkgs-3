From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Monero for upcoming hard fork (backports #48301)
Date: Thu, 18 Oct 2018 03:05:41 +0000
Message-ID: <48636.c430859749@nixpkgs.nixlore.dev>
In-Reply-To: <48636@nixpkgs.nixlore.dev>
References: <48636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48636#issuecomment-430859749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48636&attempt_id=42803249-335a-4217-8744-7063bac88531)

Attempted: monero-gui, xmr-stak

Partial log (click to expand)
```
make[3]: *** [Makefile.gn_run:336: run_ninja] Error 1
make[3]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[2]: *** [Makefile:80: sub-gn_run-pro-make_first] Error 2
make[2]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[1]: *** [Makefile:79: sub-core-make_first] Error 2
make[1]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/10d68gmmjzyi03mgps7r0v1wvy8mpg6d-qtwebengine-5.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/dxz68ww6gm5rcnn7ni5axc9vlnz76q20-monero-gui-0.13.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/23lfx95bqq7pqabwppfmkig9878w54si-xmr-stak-2.5.0.drv', '/nix/store/dxz68ww6gm5rcnn7ni5axc9vlnz76q20-monero-gui-0.13.0.3.drv' failed
```
