From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build many packages under haskell-ng.packages.ghc763
Date: Tue, 28 Apr 2015 11:28:58 +0000
Message-ID: <7583.c97026455@nixpkgs.nixlore.dev>
In-Reply-To: <7583@nixpkgs.nixlore.dev>
References: <7583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7583#issuecomment-97026455
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to reproduce that error. The command
```
$ nix-build "<nixpkgs>" -A haskell-ng.packages.ghc763.HUnit
```
succeeds fine on my machine.

Could you please be a little more specific with regard to which packages exactly fail to build?
