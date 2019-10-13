From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc844.Diff: build failed
Date: Sun, 13 Oct 2019 13:29:54 +0000
Message-ID: <70961.c541418669@nixpkgs.nixlore.dev>
In-Reply-To: <70961@nixpkgs.nixlore.dev>
References: <70961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70961#issuecomment-541418669
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup Is there a reason you're trying to get `hlint` from ghc844 (instead of ghc865)?

I think the correct fix here would be to disable the tests for just `Diff` in `configuration-ghc-8.4.x.nix`.
