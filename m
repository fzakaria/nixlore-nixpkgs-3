From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Wed, 05 Sep 2018 01:39:00 +0000
Message-ID: <45708.c418571126@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-418571126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=3878a755-c500-401c-aabe-71949bb0dca9)

Attempted: nix, nixUnstable

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/nar/1x49h2vn3fcpq5rlxjim6lwfcdjpcyk0l20qr8vhw10nyvdjvyfm.nar.xz': Error in the HTTP2 framing layer (16); retrying in 2051 ms
warning: unable to download 'https://cache.nixos.org/nar/1nbj7b5hrrg2wnsx9k57p7s55gf17r3crq3byc9r9sm825vbk507.nar.xz': HTTP error 200 (curl error: Failure when receiving data from the peer); retrying in 682 ms
warning: unable to download 'https://cache.nixos.org/nar/1nbj7b5hrrg2wnsx9k57p7s55gf17r3crq3byc9r9sm825vbk507.nar.xz': Timeout was reached (28); retrying in 1147 ms
warning: unable to download 'https://cache.nixos.org/nar/1x49h2vn3fcpq5rlxjim6lwfcdjpcyk0l20qr8vhw10nyvdjvyfm.nar.xz': Timeout was reached (28); retrying in 4159 ms
warning: unable to download 'https://cache.nixos.org/nar/1cb8rw2rprr38yx7nhc8gi1nmag1d3qpspznkg7by6v5a10vqbqj.nar.xz': HTTP error 200 (curl error: Timeout was reached); retrying in 1022 ms
warning: unable to download 'https://cache.nixos.org/nar/1nbj7b5hrrg2wnsx9k57p7s55gf17r3crq3byc9r9sm825vbk507.nar.xz': Timeout was reached (28); retrying in 2408 ms
error 9 while decompressing xz file
cannot build derivation '/nix/store/ivdjslg4a2qlzlf2yvnlb9sadm6nin5g-nix-2.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4vgpn3nj5pgvqgs9aw0p1fqfd6msmf33-nix-2.1pre6377_954d1f4d.drv': 3 dependencies couldn't be built
error: build of '/nix/store/4vgpn3nj5pgvqgs9aw0p1fqfd6msmf33-nix-2.1pre6377_954d1f4d.drv', '/nix/store/ivdjslg4a2qlzlf2yvnlb9sadm6nin5g-nix-2.1.drv' failed
```
