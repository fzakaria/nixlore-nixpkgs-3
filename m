From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS: no Cabal in the global package database
Date: Fri, 26 Jan 2018 18:07:07 +0000
Message-ID: <32847.c360859817@nixpkgs.nixlore.dev>
In-Reply-To: <32847@nixpkgs.nixlore.dev>
References: <32847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32847#issuecomment-360859817
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck, still missing Cabal:

```
{
  "owner": "NixOS",
  "repo": "nixpkgs",
  "rev": "15ce244d0cb123648e6a99086d10af122834fc41",
  "sha256": "01xrgxf31m5jzcsfha5y08lbm7hgrm6dcvc4ykrh81fcgz52nvcy"
}
```
```
$ ghcjs-pkg list
/nix/store/r7wzzjlhdfcwf36zkyxv7zhzid8hajdc-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/package.conf.d
    array-0.5.1.1
    base-4.9.0.0
    binary-0.8.3.0
    bytestring-0.10.8.1
    containers-0.5.7.1
    deepseq-1.4.2.0
    directory-1.2.6.2
    filepath-1.4.1.1
    ghc-8.0.1
    ghc-boot-8.0.1
    ghc-boot-th-8.0.1
    ghc-prim-0.5.0.0
    ghci-8.0.1
    ghcjs-prim-0.1.0.0
    ghcjs-th-0.1.0.0
    integer-gmp-1.0.0.1
    pretty-1.1.3.3
    primitive-0.6.1.0
    process-1.4.2.0
    rts-1.0
    template-haskell-2.11.0.0
    time-1.6.0.1
    transformers-0.5.2.0
    unix-2.7.2.0
```
