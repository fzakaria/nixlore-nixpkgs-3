From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Package hmatrix-gsl does not build on OSX
Date: Sat, 20 Jan 2018 18:09:02 +0000
Message-ID: <33432.c359190666@nixpkgs.nixlore.dev>
In-Reply-To: <33432@nixpkgs.nixlore.dev>
References: <33432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33432#issuecomment-359190666
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this working via
```
nix-shell -p "haskell.packages.ghc822.ghcWithPackages (pkgs: [pkgs.hmatrix-gsl])" -I nixpkgs=/Users/dom/nixpkgs
```
