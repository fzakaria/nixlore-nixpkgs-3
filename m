From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Mon, 23 Mar 2020 01:07:16 +0000
Message-ID: <80355.c602312069@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-602312069
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we can close this PR since the change is now part of #83164 and will be merged into master next Friday.

I think this PR is updating `ghc822Binary`, while https://github.com/NixOS/nixpkgs/pull/83048 is doing the same for `ghc865Binary`.  It looks like https://github.com/NixOS/nixpkgs/pull/83048 has already been merged into `haskell-updates`, but this PR still needs to be merged in.

@thefloweringash Is this correct?
