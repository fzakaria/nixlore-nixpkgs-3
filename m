From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.0 -> 1.29.1
Date: Tue, 17 Jul 2018 19:04:58 +0000
Message-ID: <43647.c405693100@nixpkgs.nixlore.dev>
In-Reply-To: <43647@nixpkgs.nixlore.dev>
References: <43647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43647#issuecomment-405693100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43647&attempt_id=92a8433b-e7d5-4586-b4cf-eca6c6619d55)

Attempted: busybox, busybox-sandbox-shell, pkgsMusl.busybox, pkgsMusl.busybox-sandbox-shell

Partial log (click to expand)
```
cannot build derivation '/nix/store/j5x44bdpfwpri8gl2wcpyj0d5nkzpv14-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/aqmcdnjz0s38qpj0vvs6az0rjljqhzcr-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mga8mldl5c18w70laccyb6k4xs5nl3wl-libkrb5-1.15.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8yvg885ww9m6qx6zgnbv7hwc0g5dqjx8-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9ql8vms7gn0rpz3ygfwpxycdiq3kapja-nghttp2-1.32.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/d8qaqsgdnjpm66zsrc0d4d9f8vg42vcx-curl-7.61.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ay05r08g43zjr0xxzxdq2yja6y9a2dbg-busybox-1.29.1.tar.bz2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fypmkcq3c6y08fl0rm46l19gg3f4dqs1-busybox-1.29.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jz36syy8zx33y4ppvp6ld9hi9kfbynmj-busybox-1.29.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/fypmkcq3c6y08fl0rm46l19gg3f4dqs1-busybox-1.29.1.drv', '/nix/store/jz36syy8zx33y4ppvp6ld9hi9kfbynmj-busybox-1.29.1.drv' failed
```
