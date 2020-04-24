From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.haskell.compiler.ghc883 is broken (bootstrap with ghc865-binary fails)
Date: Fri, 24 Apr 2020 12:53:33 +0000
Message-ID: <85924.c618990530@nixpkgs.nixlore.dev>
In-Reply-To: <85924@nixpkgs.nixlore.dev>
References: <85924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85924#issuecomment-618990530
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@monacoremo Thanks for creating this issue.

Unfortunately, we don't always check to make sure the musl builds succeed before merging stuff in.

If you wanted to fix this issue, we'd happily accept a PR.

----------------------------------

Also, @nh2 is doing a lot with the musl builds, especially in https://github.com/nh2/static-haskell-nix.  If you absolutely need a musl'd GHC, I'd suggest to use https://github.com/nh2/static-haskell-nix.
