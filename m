From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: 1.2.0-rcgit.24 -> 1.2.0-rcgit.29
Date: Sat, 09 Jun 2018 00:01:05 +0000
Message-ID: <41549.c395922186@nixpkgs.nixlore.dev>
In-Reply-To: <41549@nixpkgs.nixlore.dev>
References: <41549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41549#issuecomment-395922186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41549&attempt_id=50d6c375-6acb-4c6e-8563-f3edf12dc401)

Attempted: remmina

Partial log (click to expand)
```
cannot build derivation '/nix/store/560k72x3gw1gbis2fhxw2dsd9shsivc8-cargo-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fa14m90h5firblf1m8qf1qcgww51f3fq-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jqpisavg2c4544dpw62zch8lmgv5l4x3-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wqwg410fnw9iaym374r8zb3jd7wky8px-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yfpn31bbp0snabqyac37lkbqpy6fmig0-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/36xdfr0agr22ikp33y604zm6y103y5kh-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7kjw4gzjdzqlj0xif0pjrhcrpg46bq2n-geoclue-2.4.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/61pcl96rrw5b73wmzypvvf7cssgbn2fw-webkitgtk-2.20.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/20vwxpr8hq20ckc874myix9iaz7p7g4a-remmina-1.2.0-rcgit.29.drv': 3 dependencies couldn't be built
error: build of '/nix/store/20vwxpr8hq20ckc874myix9iaz7p7g4a-remmina-1.2.0-rcgit.29.drv' failed
```
