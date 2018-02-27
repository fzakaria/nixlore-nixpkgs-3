From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herwig: 7.1.1 -> 7.1.2
Date: Tue, 27 Feb 2018 02:58:34 +0000
Message-ID: <35704.c368730326@nixpkgs.nixlore.dev>
In-Reply-To: <35704@nixpkgs.nixlore.dev>
References: <35704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35704#issuecomment-368730326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35704&attempt_id=5deb0cbe-15c9-4ac4-8dcf-9867210d0025)

Partial log (click to expand)
```
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/vphhsb14n5nq6kbyihcz8xf93y0sgnzz-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/6019cg5b1bb20xwqsxbihi8cdjm0cpl8-rivet-2.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/59bdxkfml8y13y5kqpd2pk2qhi66zcib-thepeg-2.1.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fis8ni6i308r0v4as7sy9i6vzdg41ja6-herwig-7.1.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fis8ni6i308r0v4as7sy9i6vzdg41ja6-herwig-7.1.2.drv' failed
```
