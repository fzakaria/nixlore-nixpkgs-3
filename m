From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darktable: Fix compilation on macOS
Date: Tue, 14 Aug 2018 10:48:36 +0000
Message-ID: <44922.c412831613@nixpkgs.nixlore.dev>
In-Reply-To: <44922@nixpkgs.nixlore.dev>
References: <44922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44922#issuecomment-412831613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44922&attempt_id=862f4ced-e06b-4714-9c7a-841839f95009)

Attempted: darktable

Partial log (click to expand)
```
cannot build derivation '/nix/store/4snsw9jp3569xhmrhvclq2x0qb3w2vhv-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d5raib3mnl9jrb4r2ky4vycdgyll4567-librsvg-2.42.4.drv': 2 dependencies couldn't be built
copying path '/nix/store/yyim1aa6rp62gv08p7d3fjjhm8bswfrm-colord-1.4.2' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/fav2d69zgbnrysk6c6p1qzfr8rlpjn94-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vz3bkpqka0kmzqvnj60b8ndj8f4vbcv2-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sls3b5hzgjmzrzl741j18bfygy7aq9bj-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
warning: unable to download 'https://cache.nixos.org/nar/06wp1la41v283h9sp52wajqa8ra495i78pq83d9l763fjd6m9h57.nar.xz': Error in the HTTP2 framing layer (16); retrying in 280 ms
copying path '/nix/store/97bgwhf18q34lqrgyizg7npysk9c2fh1-colord-gtk-0.1.26' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/fyizwwg9cwqas60lv063kbwcn1lad3kc-darktable-2.4.4.drv': 3 dependencies couldn't be built
error: build of '/nix/store/fyizwwg9cwqas60lv063kbwcn1lad3kc-darktable-2.4.4.drv' failed
```
