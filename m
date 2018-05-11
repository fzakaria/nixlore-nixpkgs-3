From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_data: 0.4.8 -> 0.4.9
Date: Fri, 11 May 2018 08:58:25 +0000
Message-ID: <40326.c388305107@nixpkgs.nixlore.dev>
In-Reply-To: <40326@nixpkgs.nixlore.dev>
References: <40326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40326#issuecomment-388305107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40326&attempt_id=0ec94931-d5cb-434d-9d2c-e9eb952c4e44)

Attempted: poppler_data

Partial log (click to expand)
```
cannot build derivation '/nix/store/2gkn0sndx1d3704zzqjqcs5gs3sdvrdv-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/93dqsra1n49jfdsjhhcpylda98kqfr6r-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/cyh01dmixgk0fzl8akzc7fgpvw349w2m-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/6clk4rdi91wc0i455y4ls9vvzhspnihx-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/h8s8d9vq6nrzfmvsk6c4pq5r46sjhnhs-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0x7d8rx2w81g4g1and55kpdpjv65a0f6-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/m3g0wnvkvm4g1rzn16b38kmmzwrq5xvg-libuv-1.20.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/dz54rdkzbwfk6fdr2ixhb5xjvarkycda-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/y5i5d4q7h6szi40v27gkk26ps27hx6vq-poppler-data-0.4.9.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y5i5d4q7h6szi40v27gkk26ps27hx6vq-poppler-data-0.4.9.drv' failed
```
