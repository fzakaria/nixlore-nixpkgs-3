From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builder behaves oddly for packages with multiple libraries
Date: Mon, 16 Jul 2018 09:52:49 +0000
Message-ID: <33114.c405198261@nixpkgs.nixlore.dev>
In-Reply-To: <33114@nixpkgs.nixlore.dev>
References: <33114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33114#issuecomment-405198261
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On f3341e233051293dcc944020c43d83f84508a4a3:

```
$ ls $(nix-build -A haskellPackages.haddock-library)/lib/ghc-8.4.3/package.conf.d/
haddock-library-1.5.0.1-919WkNWGnku6Kvc4vlhbv1-attoparsec.conf
haddock-library-1.5.0.1-DfHt27RGS18LxLALgHOunK.conf
```
