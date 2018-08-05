From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Palemoon: 27.9.2 -> 27.9.4
Date: Sun, 05 Aug 2018 19:59:33 +0000
Message-ID: <44502.c410543964@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502#issuecomment-410543964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44502&attempt_id=8449ac65-2f33-4c78-88a7-b05e9c10ee2b)

Attempted: palemoon

Partial log (click to expand)
```
checking for references to /build in /nix/store/f4xla6mzanahsz4l4q2vpl817jia0wbz-texlive-bin-2017-doc...
cannot build derivation '/nix/store/wb0lm3njhm5171wjp5ms73c5vp1gbjpc-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dxr9k2w9x45fwqcl5ywyrh0ipnir6fxg-texlive-combined-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nfw63dwazmfdkf8d372x7p5mh138m86l-dblatex-0.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nkqjgrc1n006y6kba5d0xspc0r0cwxqy-gtk-doc-1.28.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jwvnbpfgyhkkdmrvx1bhnsm870v55hxq-gdk-pixbuf-2.36.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gfkx402mx4slqihg6aj6fddpm223vn4s-gtk+-2.24.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/f12pzxr8q93rz2qlxqnvh2h9zzqjwkcz-libnotify-0.7.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l42sbh4yzqrplis08wdlgyvb7hrz0kkw-palemoon-27.9.4.drv': 8 dependencies couldn't be built
error: build of '/nix/store/l42sbh4yzqrplis08wdlgyvb7hrz0kkw-palemoon-27.9.4.drv' failed
```
