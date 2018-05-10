From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] misc packages: Fewer crossAttrs
Date: Thu, 10 May 2018 19:04:01 +0000
Message-ID: <40294.c388153188@nixpkgs.nixlore.dev>
In-Reply-To: <40294@nixpkgs.nixlore.dev>
References: <40294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40294#issuecomment-388153188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40294&attempt_id=5e52b41b-c662-401d-9bf1-277f00571c4f)

Attempted: gcc, groff, libmsgpack, libpcap, librsync, libvpx

The following builds were skipped because they don't evaluate on x86_64-darwin: tcpdump

Partial log (click to expand)
```
cannot build derivation '/nix/store/93dqsra1n49jfdsjhhcpylda98kqfr6r-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/cyh01dmixgk0fzl8akzc7fgpvw349w2m-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/6clk4rdi91wc0i455y4ls9vvzhspnihx-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/h8s8d9vq6nrzfmvsk6c4pq5r46sjhnhs-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0x7d8rx2w81g4g1and55kpdpjv65a0f6-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/m3g0wnvkvm4g1rzn16b38kmmzwrq5xvg-libuv-1.20.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/dz54rdkzbwfk6fdr2ixhb5xjvarkycda-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/fnfb4syfpq9dl6r7d45diiv5klblg0ha-libmsgpack-2.1.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/swa96r3xigmjph4gx1fcldfzwq4lj2hq-librsync-2.0.2.drv': 7 dependencies couldn't be built
error: build of '/nix/store/fnfb4syfpq9dl6r7d45diiv5klblg0ha-libmsgpack-2.1.5.drv', '/nix/store/fyvg9c51dgc90fsf54bwghi6x88szlyv-gcc-wrapper-7.3.0.drv', '/nix/store/m9sng3qqbg5drmkm214qjha3kyrcqkhp-libvpx-1.7.0.drv', '/nix/store/n754z1syz1c2d11jm3kk6h3rlf1dnlbw-libpcap-1.8.1.drv', '/nix/store/qzlj934ygip37qpyy6bs21mdrn5516ri-groff-1.22.3.drv', '/nix/store/swa96r3xigmjph4gx1fcldfzwq4lj2hq-librsync-2.0.2.drv' failed
```
