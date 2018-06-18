From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc: 1.11.3 -> 1.14.3
Date: Mon, 18 Jun 2018 22:12:15 +0000
Message-ID: <42036.c398212076@nixpkgs.nixlore.dev>
In-Reply-To: <42036@nixpkgs.nixlore.dev>
References: <42036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42036#issuecomment-398212076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42036&attempt_id=95fc7d09-edf6-4e63-a6c1-6ac6b1ef3cee)

Attempted: openvdb, python27Packages.tables, python36Packages.tables

Partial log (click to expand)
```
RuntimeError: Cleaning up !
RuntimeError: HUHU !
Exception ignored in: 'exttype_dealloc.ExtTypeRaise.__dealloc__'
RuntimeError: HUHU !
RuntimeError: Cleaning up !
Exception ignored in: 'exttype_dealloc.ExtTypeRefCycleRaise.__dealloc__'
RuntimeError: Cleaning up !
building of '/nix/store/qmkvsa6llyq4w17d8lya8qbhci9wy2l2-python3.6-Cython-0.28.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/fnjjvsz4pl1s7v0bxxzl671rw1gmm1hi-python3.6-tables-3.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d01p8yaqgc6gvzs85rrdv9q2fws5inch-python2.7-tables-3.4.3.drv', '/nix/store/fnjjvsz4pl1s7v0bxxzl671rw1gmm1hi-python3.6-tables-3.4.3.drv' failed
```
