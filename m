From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to build nix package with stack for running on other linux?
Date: Fri, 28 Sep 2018 10:18:01 +0000
Message-ID: <47454.c425391353@nixpkgs.nixlore.dev>
In-Reply-To: <47454@nixpkgs.nixlore.dev>
References: <47454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47454#issuecomment-425391353
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolved!
```
nix-build -E "with import <nixos-unstable> {}; pkgs.haskell.packages.ghc843.callPackage ./default.nix {}"
```
