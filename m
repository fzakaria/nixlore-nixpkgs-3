From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: 2.17 -> 2.18
Date: Tue, 23 Oct 2018 08:46:44 +0000
Message-ID: <48863.c432155249@nixpkgs.nixlore.dev>
In-Reply-To: <48863@nixpkgs.nixlore.dev>
References: <48863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48863#issuecomment-432155249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48863&attempt_id=1cdafcb7-564c-433e-aec5-ab50d47dc8f5)

Attempted: units

Partial log (click to expand)
```
building '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv'...
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
cannot build derivation '/nix/store/igzkhf3r1r92j9ffh4ji4qzd3apnpj0l-units-2.18.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/39cvx0zm90cmb9zfz2y7lc8m3vvfvfsv-units-2.18.drv': 1 dependencies couldn't be built
error: build of '/nix/store/39cvx0zm90cmb9zfz2y7lc8m3vvfvfsv-units-2.18.drv' failed
```
