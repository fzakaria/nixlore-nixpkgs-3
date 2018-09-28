From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: 3.7.13.3 -> 3.7.13.4
Date: Fri, 28 Sep 2018 21:46:47 +0000
Message-ID: <47491.c425575183@nixpkgs.nixlore.dev>
In-Reply-To: <47491@nixpkgs.nixlore.dev>
References: <47491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47491#issuecomment-425575183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47491&attempt_id=c5ac2288-a9e8-424e-a001-4792294d5a19)

Attempted: gnuradio

Partial log (click to expand)
```
Receiving objects: 100% (266/266), 328.61 KiB | 9.96 MiB/s, done.
Resolving deltas: 100% (81/81), done.
From https://github.com/gnuradio/volk
 * branch            refs/pull/173/head -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
warning: unable to download 'https://cache.nixos.org/nar/00yagvjxf02qxv9f7afq2xbm5cs6anzn04wza7v0h8kpdcrax6bf.nar.xz': HTTP error 200 (curl error: Stream error in the HTTP/2 framing layer); retrying in 266 ms
error 9 while decompressing xz file
cannot build derivation '/nix/store/zymalds3z3vpsy9jzrzr9x2k7q55gllk-gnuradio-3.7.13.4.drv': 3 dependencies couldn't be built
error: build of '/nix/store/zymalds3z3vpsy9jzrzr9x2k7q55gllk-gnuradio-3.7.13.4.drv' failed
```
