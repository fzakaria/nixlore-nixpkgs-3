From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package sbv not recognized by ghc and ghci
Date: Sat, 25 Oct 2014 15:12:27 +0000
Message-ID: <4652.c60485811@nixpkgs.nixlore.dev>
In-Reply-To: <4652@nixpkgs.nixlore.dev>
References: <4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4652#issuecomment-60485811
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the `nix-shell -p haskellPackages.ghc -p haskellPackages.sbv --pure` command works, so probably is not a `sbv` problem per se.
But I cleared all my user profile installed programs, via `nix-env -e '*'` (reinstalling only haskell environment later), and this is the [output of a simple compilation with `ghc -v`](http://lpaste.net/113209). Still Data.SBV not found, but regrettably I don't know how to solve the problem with that information.
Also, my `/etc/nixos/configuration.nix` doesn't contain anything haskell related.

PS: do you mean that I didn't actually post my `config.nix` it or that I shouldn't?
