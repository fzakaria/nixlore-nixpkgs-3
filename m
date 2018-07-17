From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32 -> 2.32.1
Date: Tue, 17 Jul 2018 02:46:25 +0000
Message-ID: <43646.c405442255@nixpkgs.nixlore.dev>
In-Reply-To: <43646@nixpkgs.nixlore.dev>
References: <43646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43646#issuecomment-405442255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43646&attempt_id=4c01b2fb-0fb2-409a-88d3-b0ad099417b2)

Attempted: pkgsMusl.utillinux

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/zp05wdzh3jgd1qw9z51smgacqw02cxzx-libmicrohttpd-0.9.59.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/034yrnhn7cp5fxdm68lsqg5l5h29qr6k-meson-0.47.0.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/ha2s3qjl76annq6kjc8qw94n56xz9mj0-python3.6-lxml-4.2.1.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/lhj24dqvd9pcchzvd9qcxral56sgfr1m-python3-3.6.6-env.drv’: 7 dependencies couldn't be built
cannot build derivation ‘/nix/store/8s01b3k5xhchr2wiw5464dhynfr4s76p-shadow-4.5.drv’: 11 dependencies couldn't be built
cannot build derivation ‘/nix/store/l78q9gcqjclj4vy41bssv4byyxc772il-util-linux-2.32.1.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/9akq608403kwh8lrpinpajh58rdfzmxv-glib-2.56.0.drv’: 11 dependencies couldn't be built
cannot build derivation ‘/nix/store/qr7agcrdsfn2qaql5x1rnr1q9hrscl18-systemd-238.drv’: 41 dependencies couldn't be built
cannot build derivation ‘/nix/store/viwh4sv05m8fljph7i4rgf1arns2kr06-util-linux-2.32.1.drv’: 9 dependencies couldn't be built
error: build of ‘/nix/store/viwh4sv05m8fljph7i4rgf1arns2kr06-util-linux-2.32.1.drv’ failed
```
