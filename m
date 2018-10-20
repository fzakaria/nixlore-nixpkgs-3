From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.2 -> 2.5.3
Date: Sat, 20 Oct 2018 07:39:10 +0000
Message-ID: <48693.c431557733@nixpkgs.nixlore.dev>
In-Reply-To: <48693@nixpkgs.nixlore.dev>
References: <48693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48693#issuecomment-431557733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48693&attempt_id=f6c4f385-17f0-4afd-b231-0a89caf0cf2a)

Attempted: ruby

Partial log (click to expand)
```
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
cannot build derivation '/nix/store/pi86rzlgmmm20336add7lifcrfbgfv49-ruby-2.5.3.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8nz3bz9hdx7a5dp94mysj1rhazi0ghjh-source.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iz66102p4a4ivk64sy8ld140j8r5z6ng-ruby-2.5.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/01kmc1w03ll791fi9g70r4wvpfcj0jdp-ruby-2.5.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/01kmc1w03ll791fi9g70r4wvpfcj0jdp-ruby-2.5.3.drv' failed
```
