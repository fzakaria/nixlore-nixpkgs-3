From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve ELF detection for isELF
Date: Sun, 23 Sep 2018 20:00:29 +0000
Message-ID: <47244.c423843551@nixpkgs.nixlore.dev>
In-Reply-To: <47244@nixpkgs.nixlore.dev>
References: <47244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47244#issuecomment-423843551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47244&attempt_id=759a26aa-4c21-466c-b6d5-47c6c853daf9)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/hhvd335q7iffpnm4xjm00ng62sj40wl0-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/qj1fx0375cwx4dn85gkxil780v9cjjaa-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vp8l8i6djxjf0daij5g549yll6y0kb7h-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hlgbxkg525zwwga0b4l6wxy04qszzvic-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/4573wy6il5j8gz3qws86b3xzjpbk2g7s-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/1frapi1pwnxzbvnjb5qwdgyrdl7xxjz4-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/29grfk6a1v3mnrp0mgk4j49wzcsgm1va-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/n3cvyd9hrk7w1b5ad7hqgvyg967zxysf-swift-corefoundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/4gksj8f4wy3ihcsk34bfr9qf2ii2n4jc-stdenv-darwin.drv': 43 dependencies couldn't be built
error: build of '/nix/store/4gksj8f4wy3ihcsk34bfr9qf2ii2n4jc-stdenv-darwin.drv' failed
```
