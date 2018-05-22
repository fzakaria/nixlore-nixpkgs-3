From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sqlite: 3.22.0 -> 3.23.1
Date: Tue, 22 May 2018 21:45:34 +0000
Message-ID: <40626.c391151065@nixpkgs.nixlore.dev>
In-Reply-To: <40626@nixpkgs.nixlore.dev>
References: <40626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40626#issuecomment-391151065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40626&attempt_id=40110183-885a-43e9-87a7-8896fea3c161)

Attempted: sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/c0yw2dsf5rfchj44b3g4p3dk91ga9894-perl-5.24.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wm6xlb8489wf6xq6zalshg3hqx5qxvd6-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/drqyz6n770g5khb94m0sgzsf4anfc3pm-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/93nxw27mky881awx3zg86vbnl0l59mnv-libkrb5-1.15.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/78snbldhhp2kqjhrqb11a626nmkrc9yh-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5zmjzs7vbkbhffnz30k7i0dyxvz0wa6g-nghttp2-1.24.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/0jhznb9my0j4akksrzh65c1i8w9gphlq-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qrfxj9fj87mf3vn1grp32mrk3ahi7ypi-sqlite-autoconf-3230100.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mb6l65yvn269yj8z406rkricb6r5rp2d-sqlite-3.23.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/mb6l65yvn269yj8z406rkricb6r5rp2d-sqlite-3.23.1.drv' failed
```
