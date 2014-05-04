From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages_ghc782, Darwin and dynamic linking
Date: Sun, 04 May 2014 07:55:07 +0000
Message-ID: <2280.c42126992@nixpkgs.nixlore.dev>
In-Reply-To: <2280@nixpkgs.nixlore.dev>
References: <2280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2280#issuecomment-42126992
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I left the laptop to build GHC 7.8.2 with `nix-shell --arg haskellPackages 'with import <nixpkgs> {}; haskellPackages_ghc782' --option use-binary-caches false` and the compiler seems to work (however I'm seeing other problems with packages while buidling, however these should be separate stories). I'm still seeing hackage errors with GHC from binary cache. Perhaps this is some internal hydra madness?
