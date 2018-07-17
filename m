From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.60.0 -> 7.61.0
Date: Tue, 17 Jul 2018 03:05:00 +0000
Message-ID: <43639.c405444927@nixpkgs.nixlore.dev>
In-Reply-To: <43639@nixpkgs.nixlore.dev>
References: <43639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43639#issuecomment-405444927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43639&attempt_id=ebedf5d8-98af-43d0-838c-fd4db5ab71fb)

Attempted: pkgsMusl.curl

Partial log (click to expand)
```
cannot build derivation '/nix/store/vpdy9nh176vqgv9rcmc9x48x14nd0305-c-ares-1.14.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n39k6dpjy2rksqmjimix633qnn1d8kl4-libev-4.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/784i5jkprhhkf3av8yn834c6kqcjcp1a-perl-5.24.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j5x44bdpfwpri8gl2wcpyj0d5nkzpv14-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/aqmcdnjz0s38qpj0vvs6az0rjljqhzcr-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mga8mldl5c18w70laccyb6k4xs5nl3wl-libkrb5-1.15.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8yvg885ww9m6qx6zgnbv7hwc0g5dqjx8-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9ql8vms7gn0rpz3ygfwpxycdiq3kapja-nghttp2-1.32.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/d8qaqsgdnjpm66zsrc0d4d9f8vg42vcx-curl-7.61.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/d8qaqsgdnjpm66zsrc0d4d9f8vg42vcx-curl-7.61.0.drv' failed
```
