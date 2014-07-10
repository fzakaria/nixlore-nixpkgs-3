From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages_ghc704.haddock doesn't compile
Date: Thu, 10 Jul 2014 13:18:40 +0000
Message-ID: <2815.c48602643@nixpkgs.nixlore.dev>
In-Reply-To: <2815@nixpkgs.nixlore.dev>
References: <2815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2815#issuecomment-48602643
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley, have you had a chance to investigate this issue further? I worry about this error because it's an indication of a serious underlying problem, IMHO. Something isn't right in the way hscolour is set-up in `haskell-packages.nix`.
