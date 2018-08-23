From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc784.ghcWithHoogle doesn't build
Date: Thu, 23 Aug 2018 14:17:31 +0000
Message-ID: <35229.c415430575@nixpkgs.nixlore.dev>
In-Reply-To: <35229@nixpkgs.nixlore.dev>
References: <35229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35229#issuecomment-415430575
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc784 is no longer supported on master.
This works with the default supported ghc:
```
nix-shell -p "haskell.packages.ghc843.ghcWithHoogle (haskellPackages: with haskellPackages; [ ])"
```
