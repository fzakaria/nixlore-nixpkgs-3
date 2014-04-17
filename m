From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages_ghc782, Darwin and dynamic linking
Date: Thu, 17 Apr 2014 09:29:28 +0000
Message-ID: <2280.c40696636@nixpkgs.nixlore.dev>
In-Reply-To: <2280@nixpkgs.nixlore.dev>
References: <2280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2280#issuecomment-40696636
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked! :)
However i ended up with a haddock error i've mentioned:

```
[21 of 21] Compiling Control.Monad.Cont ( Control/Monad/Cont.hs, dist/build/Control/Monad/Cont.o )
In-place registering mtl-2.1.3.1...
Running Haddock for mtl-2.1.3.1...
Preprocessing library mtl-2.1.3.1...
haddock: unrecognized option `--package=mtl-2.1.3.1'
unrecognized option `--verbose'
Usage: haddock [OPTION...] file...
```
