From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscope: init at 1.4.1
Date: Fri, 13 Jul 2018 00:26:33 +0000
Message-ID: <43438.c404689900@nixpkgs.nixlore.dev>
In-Reply-To: <43438@nixpkgs.nixlore.dev>
References: <43438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43438#issuecomment-404689900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43438&attempt_id=ec11e245-4aaf-491f-8dae-275618f490b3)

Attempted: pkgsMusl.xscope

Partial log (click to expand)
```
cannot build derivation '/nix/store/33v1b4z55yms9d0n8x37lb8wkhp4a9ss-libX11-1.6.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/hjbavvknkc7k17c6nl2a4ynd9h30x4hq-perl-XML-Parser-2.44.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1h63xicm2f5vgawlkjgixjn6bz0az7vq-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9rrnbnm3bhha39i2gpgxrp9mjadzqvyc-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/ki62lwjd409c641j6xzr9cq8kxvklrkw-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/3czgxwc74yb54h3brlm292cpmvi9h9bb-util-linux-2.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0q3vdadzsw0iwfwjdxs381nm2fysyh2q-libSM-1.2.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9r89sr48h5hd9ffigfrf1j8ih89xl85k-libXt-1.1.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/12w2x4a5a3s7a320rk6pq1g1njr03b2j-xscope-1.4.1.drv': 5 dependencies couldn't be built
error: build of '/nix/store/12w2x4a5a3s7a320rk6pq1g1njr03b2j-xscope-1.4.1.drv' failed
```
