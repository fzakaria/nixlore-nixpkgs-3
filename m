From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: drop compiler version 8.4.2; we prefer 8.4.3
Date: Sun, 17 Jun 2018 09:24:07 +0000
Message-ID: <42123.c397866078@nixpkgs.nixlore.dev>
In-Reply-To: <42123@nixpkgs.nixlore.dev>
References: <42123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42123#issuecomment-397866078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42123&attempt_id=dd688688-3854-49c8-b92c-16b2c55145d6)

Attempted: haskell.compiler.ghcjs84

Partial log (click to expand)
```
    Binding
Warning: Check: could not find link destinations for:
    pmcheck pmcheckGuards pmcheckHd
Warning: Match: could not find link destinations for:
    MatchId
building of '/nix/store/z8cikyx1rjd6ibcfw9v9fikhfc4lmbrm-ghc-api-ghcjs-8.4.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/55di0zy4s25xs7i8v26p0zvqqqnqdi2a-haddock-api-ghcjs-2.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xlgvcim9lip9i3crmjic41l2wb29pihf-ghcjs-8.4.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zbfg7abk1j3xli0c7m4dlzqz23kr2c4k-ghcjs-8.4.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zbfg7abk1j3xli0c7m4dlzqz23kr2c4k-ghcjs-8.4.0.1.drv' failed
```
