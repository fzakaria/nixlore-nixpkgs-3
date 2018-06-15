From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge: add patch for libtorrent >=0.16 compat
Date: Fri, 15 Jun 2018 01:55:30 +0000
Message-ID: <42045.c397490454@nixpkgs.nixlore.dev>
In-Reply-To: <42045@nixpkgs.nixlore.dev>
References: <42045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42045#issuecomment-397490454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42045&attempt_id=28c6a07c-a193-41be-8b09-8083716c1cfb)

Attempted: deluge

Partial log (click to expand)
```
collected 66 items

tests/test_common.py ................................................... [ 77%]
.......                                                                  [ 87%]
tests/test_cryptography.py ....                                          [ 93%]
tests/test_pyopenssl.py ....                                             [100%]

========================== 66 passed in 2.39 seconds ===========================
cannot build derivation '/nix/store/i7rfa09wrh7lphmyhrss0qizdwz8zr94-python2.7-deluge-1.3.15.drv': 1 dependencies couldn't be built
error: build of '/nix/store/i7rfa09wrh7lphmyhrss0qizdwz8zr94-python2.7-deluge-1.3.15.drv' failed
```
