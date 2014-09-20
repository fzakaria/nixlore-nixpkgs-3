From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix uses deprecated ghc-pkg package databases
Date: Sat, 20 Sep 2014 22:43:48 +0000
Message-ID: <4062.c56282713@nixpkgs.nixlore.dev>
In-Reply-To: <4062@nixpkgs.nixlore.dev>
References: <4062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4062#issuecomment-56282713
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I removed it but I'm still getting the error: 

```
Creating package registration file:
/nix/store/zg2h06xrw6k9j7pwvy3rj38x8q630mmc-haskell-hscolour-ghc7.9.20140820-1.20.3-shared/lib/ghc-7.9.20140820/package.conf.d/hscolour-1.20.3.conf
ghc-pkg: ghc no longer supports single-file style package databases (/nix/store/zg2h06xrw6k9j7pwvy3rj38x8q630mmc-haskell-hscolour-ghc7.9.20140820-1.20.3-shared/lib/ghc-7.9.20140820/package.conf.d/hscolour-1.20.3.installedconf) use 'ghc-pkg init' to create the database with the correct format.
builder for `/nix/store/z4h3n03zyj06qn9321a4x1nr3msfprqd-haskell-hscolour-ghc7.9.20140820-1.20.3-shared.drv' failed with exit code 1
cannot build derivation `/nix/store/1jpfx6k4lvvyjszclpfk3zp0yahajwpf-haskell-semigroups-ghc7.9.20140820-0.15.3-shared.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/3rfdlzsw8ap1lcywqrjh110h0vgjfn1m-haskell-env-ghc-7.9.20140820.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/j5v0c8hfa0bsq7dm50jx2l6qr0d3fyq9-env-ghcDevEnv.drv': 1 dependencies couldn't be built
error: build of `/nix/store/j5v0c8hfa0bsq7dm50jx2l6qr0d3fyq9-env-ghcDevEnv.drv' failed
```
