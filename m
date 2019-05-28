From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init maintainers/scripts/update-hackage
Date: Tue, 28 May 2019 02:36:29 +0000
Message-ID: <62105.c496343733@nixpkgs.nixlore.dev>
In-Reply-To: <62105@nixpkgs.nixlore.dev>
References: <62105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62105#issuecomment-496343733
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How often do you make such changes to hackage2nix ? 

I don't say this script should necessarily be used to update upstream nixpkgs but I find it helpful to experiment a bit on a local repo as it deals with some technicalities (for instance setting --hackage does not automatically adapt the path to preferred-version in hackage2nix).
As I see it, I could add a disclaimer "don't submit any changes to nxios/nixpkgs, use github.com/cabal2nix scripts instead "  or I could make it so that it fetches github's cabal2nix instead ?

I spend more time trying to regenerate the hackage packages than I did for vim/lua while the haskell tooling is the more advanced. Just the cabal2nix scripts assume too much (about paths) for simple tinkering (and are mostly silent, I've added some echo statements in my fork so that it gets easier to understand what's going on).
