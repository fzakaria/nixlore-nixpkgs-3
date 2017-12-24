From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump lhapdf, yoda, rivet
Date: Sun, 24 Dec 2017 01:00:56 +0000
Message-ID: <33019.r85432146@nixpkgs.nixlore.dev>
In-Reply-To: <33019@nixpkgs.nixlore.dev>
References: <33019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33019#pullrequestreview-85432146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
make[3]: *** [Makefile:751: test-suite.log] Error 1
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/29l9k40cljmvr0ln7zw82vk77y82sg4l-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/h9pad136gzncyaj4452fij8baqnyl78a-rivet-2.6.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h9pad136gzncyaj4452fij8baqnyl78a-rivet-2.6.0.drv' failed
```
