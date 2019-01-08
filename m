From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc863.hpc-coveralls fails to configure (deps too restrictive)
Date: Tue, 08 Jan 2019 05:33:44 +0000
Message-ID: <53626.c452180962@nixpkgs.nixlore.dev>
In-Reply-To: <53626@nixpkgs.nixlore.dev>
References: <53626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53626#issuecomment-452180962
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking `hackage-packages.nix`: scotty appears to be the only reverse-dependency of `hpc-coveralls`, and it can be disabled with a flag.
