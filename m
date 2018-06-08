From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.4.3 -> 2.4.4
Date: Fri, 08 Jun 2018 19:09:03 +0000
Message-ID: <41718.c395859936@nixpkgs.nixlore.dev>
In-Reply-To: <41718@nixpkgs.nixlore.dev>
References: <41718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41718#issuecomment-395859936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41718&attempt_id=825ed44e-8222-403c-b324-b51ca1bc42d7)

Attempted: darktable

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/vhmf28hfxpzxa86mja42pi0yd97div6q-rustc-1.26.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/560k72x3gw1gbis2fhxw2dsd9shsivc8-cargo-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fa14m90h5firblf1m8qf1qcgww51f3fq-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wqwg410fnw9iaym374r8zb3jd7wky8px-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yfpn31bbp0snabqyac37lkbqpy6fmig0-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/36xdfr0agr22ikp33y604zm6y103y5kh-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r35w7cslnj3aq5927d15l43n1ckd9jff-darktable-2.4.4.drv': 4 dependencies couldn't be built
error: build of '/nix/store/r35w7cslnj3aq5927d15l43n1ckd9jff-darktable-2.4.4.drv' failed
```
