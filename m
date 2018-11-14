From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Wed, 14 Nov 2018 01:44:56 +0000
Message-ID: <50212.c438506586@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438506586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=d5d06f5d-1a2c-4f64-9921-2a254b87c11f)

Attempted: pkgsCross.aarch64-multiplatform.talloc, pkgsCross.powernv.talloc, tests.cross.aarch64-multiplatform, tests.cross.mingwW64, tests.cross.musl64, tests.cross.fuloongminipc

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsCross.mingwW64.talloc

Partial log (click to expand)
```
cannot build derivation '/nix/store/jhy2fbyd1vb1c06g0ch116j0yzdjswqx-powerpc64le-unknown-linux-gnu-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mjhswy85za756km5c986w8fwjqp3gbgk-powerpc64le-unknown-linux-gnu-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/a9l4yhcd949kzpfcps7rzb49zpanhphj-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/44fmr4idjlcyi3ckhx0wvxx11ahgfcr6-ncurses-6.1-powerpc64le-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fb4mq9cxf60sq7l2f004wrjfw2f9fny1-zlib-1.2.11-powerpc64le-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v902d570qvkcqs4z02wvi343ghqblix7-libxml2-2.9.8-powerpc64le-unknown-linux-gnu.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bzrh7irsvf95w2py0riwp46a6gpjx37c-readline-6.3p08-powerpc64le-unknown-linux-gnu.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kpff95hz3a548cz356vgyy616l2ih4xr-libxslt-1.1.32-powerpc64le-unknown-linux-gnu.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/iavzgcjrlfrn9pbr5l4ax2jypz51xraz-talloc-2.1.14-powerpc64le-unknown-linux-gnu.drv': 4 dependencies couldn't be built
error: build of '/nix/store/31xg5am39iwr8dr2anbjv6541nbbfxk9-test-file-5.34-x86_64-unknown-linux-musl.drv', '/nix/store/8zl1q7sdd7q4j6i1wr3sf1r14354bdqg-test-hello-2.10-mipsel-unknown-linux-gnu.drv', '/nix/store/905f9gigzz4awvjckbqa119b2cvcphpn-test-hello-2.10-x86_64-pc-mingw32.drv', '/nix/store/iavzgcjrlfrn9pbr5l4ax2jypz51xraz-talloc-2.1.14-powerpc64le-unknown-linux-gnu.drv', '/nix/store/jjp029zylglmkniai191y5nks22kjp4s-test-file-5.34-winlinks-x86_64-pc-mingw32.drv', '/nix/store/mlvwi3j68pi2lsqm9rgmwz0wg227y5x5-talloc-2.1.14-aarch64-unknown-linux-gnu.drv', '/nix/store/q6xqqy17864g80q0wm0cvkvwbcyb14ki-test-file-5.34-aarch64-unknown-linux-gnu.drv', '/nix/store/shpxls619jlqv1qb85fv8llpay6byf8n-test-file-5.34-mipsel-unknown-linux-gnu.drv', '/nix/store/y2mc8kx8vw4vyir1hd6id1gkjnhnpyjc-test-hello-2.10-aarch64-unknown-linux-gnu.drv', '/nix/store/yavw1gh54fl74qws5h0j5152lyvsgdrm-test-hello-2.10-x86_64-unknown-linux-musl.drv' failed
```
