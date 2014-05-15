From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cabal2nix derivation for haskellPackages.fayText
Date: Thu, 15 May 2014 08:12:29 +0000
Message-ID: <2647.c43180252@nixpkgs.nixlore.dev>
In-Reply-To: <2647@nixpkgs.nixlore.dev>
References: <2647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2647#issuecomment-43180252
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks pretty good! Now all that's missing is an entry in `pkgs/top-level/haskell-packages.nix` that registers this expression in the global catalog. If you search for `fay` in that file, you'll immediately and example of how that's done.
