From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install 1.24 attempts to create /homeless-shelter/.cabal/config causing builds to break
Date: Sun, 17 Sep 2017 09:40:38 +0000
Message-ID: <16144.c330032434@nixpkgs.nixlore.dev>
In-Reply-To: <16144@nixpkgs.nixlore.dev>
References: <16144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16144#issuecomment-330032434
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would anyone call `cabal build` inside of a Nix build? Just run `runhaskell Setup.hs build` to achieve the same effect with *way* less moving parts involved.
