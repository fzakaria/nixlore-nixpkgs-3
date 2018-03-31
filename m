From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.11.1 -> 2.11.2
Date: Sat, 31 Mar 2018 16:52:26 +0000
Message-ID: <38236.c377706890@nixpkgs.nixlore.dev>
In-Reply-To: <38236@nixpkgs.nixlore.dev>
References: <38236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38236#issuecomment-377706890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38236&attempt_id=43b40bc7-734a-4114-99a3-2d73ceb9334a)

Attempted: gqrx

Partial log (click to expand)
```
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/qld87hsx4y62izvlal4kr084k0rv6v9h-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/6hi01sgpmv1zbgyicm21041f31jib00v-gnuradio-3.7.11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x4dy2sllbdacwsc3nnl9i727q5di7fbc-gnuradio-osmosdr-0.1.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zg8x2pcs1qmq0a9zhd5j3arkrghsxy2h-gqrx-2.11.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/zg8x2pcs1qmq0a9zhd5j3arkrghsxy2h-gqrx-2.11.2.drv' failed
```
