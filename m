From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.6.1 -> 0.6.2
Date: Mon, 08 Oct 2018 01:36:52 +0000
Message-ID: <48027.c427704498@nixpkgs.nixlore.dev>
In-Reply-To: <48027@nixpkgs.nixlore.dev>
References: <48027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48027#issuecomment-427704498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48027&attempt_id=0d9ab026-908c-40eb-92c2-cf3d46831dc1)

Attempted: nheko

Partial log (click to expand)
```
copying path '/nix/store/hlfl7qqxnvcin596mzfpz7dw88vmljhk-harfbuzz-icu-1.8.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8s2s1hjdvdnhl51hvxxanaskdk09hm5x-gst-plugins-base-1.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4s2z5fzlf10j0s1aq73zz1l9gb9wy0a0-boost-1.67_0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i3gscvqdnxg0nj9xkln03yicw3fxyh3r-mtxclient-0.2.0' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/0z8a3jsw0n3s414rvj8qrmpvykcgv31w2z8kscsgr5xsc8qwpqbw.nar.xz': HTTP error 503; retrying in 313 ms
error 7 while decompressing xz file
warning: unable to download 'https://cache.nixos.org/nar/0cdyds6xjj9rggf11cx36mw3ydi80i8css9czy2w6llyfj9lvyc4.nar.xz': HTTP error 503; retrying in 261 ms
error 7 while decompressing xz file
cannot build derivation '/nix/store/wmhkygv3kiarnj64f4ch90asjr0n5f14-nheko-0.6.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/wmhkygv3kiarnj64f4ch90asjr0n5f14-nheko-0.6.2.drv' failed
```
