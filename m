From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-headers: 4.15 -> 4.18.3
Date: Tue, 21 Aug 2018 09:46:08 +0000
Message-ID: <45337.c414616874@nixpkgs.nixlore.dev>
In-Reply-To: <45337@nixpkgs.nixlore.dev>
References: <45337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45337#issuecomment-414616874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45337&attempt_id=a13b8d24-87a4-4cda-9e79-2355f910fe97)

Attempted: linuxHeaders

Partial log (click to expand)
```
cannot build derivation '/nix/store/8cbvnk109kqmz24g28mqdihpq38kwk37-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a7fc9rfn18lprlsz7gpxn5la5gwjsdhs-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wf3vpl8xswy57vadcsya9ld69h9pdd11-gcc-wrapper-7.3.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/95c4awyr7l0jq84wpvbb2dlj3qrmlazm-hook.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fzjf9yivnbqn7dp58ahpayj75lz14ga0-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1fk9dwifvr37mhl2y6gyh63qb2rr1027-stdenv-linux.drv': 29 dependencies couldn't be built
cannot build derivation '/nix/store/45c96bxrwqyb1lg08jfiykflap930cpr-stdenv-linux.drv': 29 dependencies couldn't be built
cannot build derivation '/nix/store/rq4h4dy4ni7pciwxwz0sqhkxchznxgqd-perl-5.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a8ikxsximjsi5yl81gpw5nh0v0vamkyf-linux-headers-4.18.3.drv': 4 dependencies couldn't be built
error: build of '/nix/store/a8ikxsximjsi5yl81gpw5nh0v0vamkyf-linux-headers-4.18.3.drv' failed
```
