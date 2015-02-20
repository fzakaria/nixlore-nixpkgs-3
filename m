From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellMode ghci-ng: <command line>: cannot satisfy -package-id
Date: Fri, 20 Feb 2015 09:47:13 +0000
Message-ID: <6466.c75212784@nixpkgs.nixlore.dev>
In-Reply-To: <6466@nixpkgs.nixlore.dev>
References: <6466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6466#issuecomment-75212784
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the output of `cabal repl --with-ghc=ghci-ng -v`:
```
/home/meditans/.nix-profile/bin/ghci-ng --numeric-version
creating dist/build
creating dist/build/autogen
Preprocessing library subTranslate-0.0.0...
/home/meditans/.nix-profile/bin/ghci-ng --info
/home/meditans/.nix-profile/bin/ghci-ng --info
creating dist/build
/home/meditans/.nix-profile/bin/ghci-ng --make -fbuilding-cabal-package -O -static -dynamic-too -dynosuf dyn_o -dynhisuf dyn_hi -outputdir dist/build -odir dist/build -hidir dist/build -stubdir dist/build -i -idist/build -isrc -idist/build/autogen -Idist/build/autogen -Idist/build -optP-include -optPdist/build/autogen/cabal_macros.h -package-name subTranslate-0.0.0 -hide-all-packages -package-db dist/package.conf.inplace -package-id base-4.7.0.2-cb23b5265b6e147094c0cd9ac819acb1 -package-id foldl-1.0.7-3fec37e2aa835572fc0afc661c5086cb -package-id subtitleParser-0.5-9216ec2ebd5976101525102b393ac88e -package-id turtle-1.0.1-679436c94e36feb45583648eb4350951 -XHaskell2010 SubTranslate SubTranslate.Internal -Wall
<command line>: cannot satisfy -package-id foldl-1.0.7-3fec37e2aa835572fc0afc661c5086cb
(use -v for more information)
```
