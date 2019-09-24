From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcjs86: Bump ghc-8.6 branch, fix build.
Date: Tue, 24 Sep 2019 08:16:38 +0000
Message-ID: <68989.c534447262@nixpkgs.nixlore.dev>
In-Reply-To: <68989@nixpkgs.nixlore.dev>
References: <68989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68989#issuecomment-534447262
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `meta.hydraPlatforms = []` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghcjs-ng/default.nix#L107) prevent it from being built?
