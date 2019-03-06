From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Wed, 06 Mar 2019 21:13:23 +0000
Message-ID: <36200.c470278863@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-470278863
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the state of this? Is this related to the cross compilation support that I can get (in theory) via
```
nix-build -A pkgsCross.mingw32.haskellPackages.hello
```
or is that separate endevour?

(I’d be very keen on using nix and cross compilations to make the Windows releases for [`tttool`](https://github.com/entropia/tip-toi-reveng), my probably most impactful Haskell program so far.)
