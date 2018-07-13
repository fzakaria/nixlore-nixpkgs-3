From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 20160818 -> 2018-07-08
Date: Fri, 13 Jul 2018 03:56:00 +0000
Message-ID: <43457.c404718475@nixpkgs.nixlore.dev>
In-Reply-To: <43457@nixpkgs.nixlore.dev>
References: <43457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43457#issuecomment-404718475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43457&attempt_id=6e444081-1eec-4ea3-89ef-31f74ac5684c)

Attempted: pkgsMusl.abc-verifier

Partial log (click to expand)
```
cannot build derivation '/nix/store/hjbavvknkc7k17c6nl2a4ynd9h30x4hq-perl-XML-Parser-2.44.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1h63xicm2f5vgawlkjgixjn6bz0az7vq-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9rrnbnm3bhha39i2gpgxrp9mjadzqvyc-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/ki62lwjd409c641j6xzr9cq8kxvklrkw-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/3czgxwc74yb54h3brlm292cpmvi9h9bb-util-linux-2.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5rqshynav9c7pw3875181wgivwmznv3p-e2fsprogs-1.44.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/azqwjlv2jl13vywf3m3a7bgcpcbmd4lr-libarchive-3.3.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/ci1qidycqs3fahj8fndpmgfarbsdc7g5-cmake-3.11.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/qf0mbrqkbp29crx8rbcvgpg1rwgwccx8-abc-verifier-2018-07-08.drv': 5 dependencies couldn't be built
error: build of '/nix/store/qf0mbrqkbp29crx8rbcvgpg1rwgwccx8-abc-verifier-2018-07-08.drv' failed
```
