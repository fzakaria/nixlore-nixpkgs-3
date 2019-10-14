From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc844.Diff: build failed
Date: Mon, 14 Oct 2019 03:28:50 +0000
Message-ID: <70961.c541492436@nixpkgs.nixlore.dev>
In-Reply-To: <70961@nixpkgs.nixlore.dev>
References: <70961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70961#issuecomment-541492436
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason you're trying to get `hlint` from ghc844 (instead of ghc865)?

Maybe not , I just don't really sure about compatibly of using tools from different version (`hie` and `ghcide`, for example provided version specific tool instead of generic one; so I assume version matched would be better)

Alternate to disabling the check, I've found related [issue](https://github.com/commercialhaskell/stackage/issues/4289) that mention a patch.
