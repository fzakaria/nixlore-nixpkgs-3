From: "artempyanykh" <artempyanykh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Thu, 21 Feb 2019 12:29:10 +0000
Message-ID: <55703.c465982177@nixpkgs.nixlore.dev>
In-Reply-To: <55703@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#issuecomment-465982177
X-GitHub-Login: artempyanykh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `nix-env -qaP -A haskell.packages.ghc8xx` works.
* ghc844 builds just fine.
* sphinx_1_7_9 moved under pyhon_packages.
* Old version-pinned derivations in 822/844 configurations are removed.

@peti looks good?
