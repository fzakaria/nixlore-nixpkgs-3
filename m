From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: disallow cc in perl
Date: Sun, 23 Sep 2018 06:28:40 +0000
Message-ID: <47207.c423795113@nixpkgs.nixlore.dev>
In-Reply-To: <47207@nixpkgs.nixlore.dev>
References: <47207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47207#issuecomment-423795113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47207&attempt_id=6d861f97-6180-44ae-aab9-7f53ce6838bc)

Attempted: perl

Partial log (click to expand)
```
cannot build derivation '/nix/store/rz1px53nf21xyxl9yf1ac0x0avsnhcb5-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5lfg0ld7ng28y2rkw13fnahj22lxkgpx-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4x0aziy9q50jsyjy0l785psagqbq6ddd-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5h9fsw8j5hrr94jxrswg2knm2wqf9j91-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/9kpqhy6kipicip68zm0dmcnl62rr6z3j-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/majzippsmhrsi0kfikff5fdm49jcc4y8-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/2vpazscirkvy47spsds7ghv9ca6cjyc4-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/b9gnd456qbnv6xlhqq8a0pbxc5r59i5i-stdenv-darwin.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/qsiia4034g244p32dlskr5g8faw1gd0z-perl-5.28.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/qsiia4034g244p32dlskr5g8faw1gd0z-perl-5.28.0.drv' failed
```
