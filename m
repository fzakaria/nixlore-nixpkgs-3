From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] img2pdf init at 0.3.1
Date: Thu, 09 Aug 2018 19:13:20 +0000
Message-ID: <44833.c411865840@nixpkgs.nixlore.dev>
In-Reply-To: <44833@nixpkgs.nixlore.dev>
References: <44833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44833#issuecomment-411865840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44833&attempt_id=86f37170-70f8-4c5e-acee-72928c467928)

Attempted: img2pdf, pdftk

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-gcj-6.4.0.drv-0/build/build-x86_64-apple-darwin/fixincludes'
make[2]: *** [Makefile:2777: all-build-fixincludes] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gcj-6.4.0.drv-0/build'
make[1]: *** [Makefile:18768: stage1-bubble] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gcj-6.4.0.drv-0/build'
make: *** [Makefile:19073: bootstrap] Error 2
builder for '/nix/store/l88cyq8rkf5qmarfqxvdmzycf1jis7sq-gcj-6.4.0.drv' failed with exit code 2
cannot build derivation '/nix/store/8dyc6j7qpxj1l0cq13ccfdcv6z50p9bk-gcj-wrapper-6.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/irkyfknwdl9zc8xq40npxj7vv20hbcjh-pdftk-2.02.drv': 2 dependencies couldn't be built
error: build of '/nix/store/irkyfknwdl9zc8xq40npxj7vv20hbcjh-pdftk-2.02.drv' failed
```
