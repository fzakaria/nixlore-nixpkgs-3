From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update some elementary thirdparty apps
Date: Wed, 31 Oct 2018 23:21:57 +0000
Message-ID: <49560.c434880627@nixpkgs.nixlore.dev>
In-Reply-To: <49560@nixpkgs.nixlore.dev>
References: <49560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49560#issuecomment-434880627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49560&attempt_id=e3a5c7a9-8d7c-4ff2-8496-8987b99ba481)

Attempted: aesop, bookworm, hashit, notejot, quilter, regextester, spice-up

Partial log (click to expand)
```
[ 57%] Built target CXXExceptions_optimised
[ 57%] Built target ProtocolCreation
[ 57%] Built target RuntimeTest_optimised
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/dcy7ng9hw9mbnns1s98afz67hhxn8wdm-libobjc2-1.8.1.drv' failed with exit code 2
cannot build derivation '/nix/store/qba6khj8pbbwi5hz99ib38gb6jd0ik75-gnustep-make-2.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/16rxz9v9b9a26grlzd6vgmniq61i2r01-gnustep-base-1.25.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/63k7k06hlg3fxr2lzhy1q2h38fh0zfb4-unar-1.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2zr7z5in56j1hznav5iwz5xvadh8f3wf-bookworm-2018-10-21.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2zr7z5in56j1hznav5iwz5xvadh8f3wf-bookworm-2018-10-21.drv' failed
```
