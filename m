From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-qt: init at 0.18.1.4
Date: Tue, 30 Oct 2018 09:43:41 +0000
Message-ID: <46760.c434234286@nixpkgs.nixlore.dev>
In-Reply-To: <46760@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760#issuecomment-434234286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46760&attempt_id=1c4161ea-139e-4fac-84f2-5143b93a3911)

Attempted: particl-qt

Partial log (click to expand)
```
libtool: warning: library '/nix/store/19xzi4s6ds8dijrla68543y11rkari2m-qtbase-5.11.1/lib/libQt5Core.la' was moved.
g++: error: libparticl_wallet.a: No such file or directory
make[2]: *** [Makefile:4840: qt/test/test_particl-qt] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/particl-core-0.17.0.2/src'
make[1]: *** [Makefile:11905: all-recursive] Error 1
make[1]: Leaving directory '/build/particl-core-0.17.0.2/src'
make: *** [Makefile:796: all-recursive] Error 1
builder for '/nix/store/ywpzc8rja3h7965r9a1xkh6bass8wvm5-particl-qt-0.17.0.2.drv' failed with exit code 2
error: build of '/nix/store/ywpzc8rja3h7965r9a1xkh6bass8wvm5-particl-qt-0.17.0.2.drv' failed
```
