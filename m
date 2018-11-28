From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross-compilation fixes
Date: Wed, 28 Nov 2018 03:10:57 +0000
Message-ID: <51154.c442303226@nixpkgs.nixlore.dev>
In-Reply-To: <51154@nixpkgs.nixlore.dev>
References: <51154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51154#issuecomment-442303226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51154&attempt_id=da425839-aa53-4ef9-8bec-8758746db8cf)

Attempted: freetype, libpfm, wayland

Partial log (click to expand)
```
cannot build derivation '/nix/store/bhk6vzw9f73ss6q7f8fj87indlqq44p6-openssl-1.0.2q.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4c2s058z9az4gqm6qpmgv7004ljrhpws-expect-5.45.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hwk5r2wkq3m1zyp6q5xqfgp9nh7jickm-freetype-2.9.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/q56cz2vdpk2ixbnsq5a071ccaxgi28js-readline-6.3p08.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xjdvzp1l5rka2gh55mwf078yr1l9vxwv-dejagnu-1.6.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vjzvg856fw71ij0r0g8hqn512za74vag-python-2.7.15.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/fci7i864jx1gcq27fj90j9jwp7x0dd2h-libffi-3.2.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/d0l2zahr99nczia73bn8kaf934yljvw2-libxml2-2.9.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9jvgk4q91rp881y8zvvp0l1zr2ys4nz1-wayland-1.16.0.drv': 6 dependencies couldn't be built
error: build of '/nix/store/7jkfrffmj7l43zacn0xlngl8jsbcf164-libpfm-4.10.1.drv', '/nix/store/9jvgk4q91rp881y8zvvp0l1zr2ys4nz1-wayland-1.16.0.drv', '/nix/store/hwk5r2wkq3m1zyp6q5xqfgp9nh7jickm-freetype-2.9.drv' failed
```
