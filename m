From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.idris standard libraries are missing from the derivation
Date: Wed, 08 Apr 2015 14:19:08 +0000
Message-ID: <7014.c90930361@nixpkgs.nixlore.dev>
In-Reply-To: <7014@nixpkgs.nixlore.dev>
References: <7014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7014#issuecomment-90930361
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that Idris can't deal with being installed by `cabal copy && cabal register` rather than `cabal install`? Maybe they have some custom Setup.hs code that doesn't work in that case?
