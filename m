From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 8.4/8.2 in sandboxed builds
Date: Sun, 03 Jun 2018 19:18:26 +0000
Message-ID: <41411.c394184671@nixpkgs.nixlore.dev>
In-Reply-To: <41411@nixpkgs.nixlore.dev>
References: <41411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41411#issuecomment-394184671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41411&attempt_id=f4fb2a81-fb37-4b1d-9b3d-a5d087db8945)

Attempted: haskell.compiler.ghcjs

Partial log (click to expand)
```
installing
Installing library in /nix/store/jdzn6msni4mnv04m3ldivfbqw9g73qg6-ghc-api-ghcjs-8.2.2/lib/ghc-8.2.2/ghc-api-ghcjs-8.2.2
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jdzn6msni4mnv04m3ldivfbqw9g73qg6-ghc-api-ghcjs-8.2.2/lib
building of '/nix/store/amip5rqcnqq2852injic117j8w3qilbw-ghc-api-ghcjs-8.2.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/gkq8bxrqcdxq5gnqg44g9l4q2l1w9q00-haddock-api-ghcjs-2.18.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/piym2dhnpnag1k6wzwa97gbpjmj8i7dw-ghcjs-8.2.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3iq5cnjhsv1d83afq9daq34h0g72pv4w-ghcjs-8.2.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3iq5cnjhsv1d83afq9daq34h0g72pv4w-ghcjs-8.2.0.1.drv' failed
```
