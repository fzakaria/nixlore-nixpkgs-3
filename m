From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl updated, tested on nixos x86_64
Date: Sat, 20 Oct 2018 23:38:08 +0000
Message-ID: <48763.c431626351@nixpkgs.nixlore.dev>
In-Reply-To: <48763@nixpkgs.nixlore.dev>
References: <48763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48763#issuecomment-431626351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48763&attempt_id=60854dd0-5ce9-4a98-807c-43921c3aa44c)

Attempted: maxima

Partial log (click to expand)
```
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
cannot build derivation '/nix/store/s9d7ik6zh7pixa3fxn5f1990s7cy4hvs-sbcl-1.4.12-source.tar.bz2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8njslf40hc1sz0bc1n5cv9piksr5d7lv-sbcl-1.4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/psy4x4wg8vjk6r8qh7ijli1lr7qd0bds-maxima-5.41.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/psy4x4wg8vjk6r8qh7ijli1lr7qd0bds-maxima-5.41.0.drv' failed
```
