From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Thu, 20 Feb 2020 00:57:35 +0000
Message-ID: <80355.c588554964@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-588554964
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler We often ask that changes to stuff in `pkgs/development/haskell-modules/` go to the `haskell-updates` branch, but we're not as strict about changes to `pkgs/development/compilers/ghc`.  Let's wait and see what @Ericson2314 / @matthewbauer / @peti have to say about this PR.

That said, rebasing this on `haskell-updates` wouldn't be a problem for us.
