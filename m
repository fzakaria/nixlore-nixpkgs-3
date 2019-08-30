From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding cabal in ghc
Date: Fri, 30 Aug 2019 12:33:04 +0000
Message-ID: <67761.c526583989@nixpkgs.nixlore.dev>
In-Reply-To: <67761@nixpkgs.nixlore.dev>
References: <67761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67761#issuecomment-526583989
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> commit 2e08ac7 changed ghc 8.6.5 to use cabal 3

That is not quite correct. The commit builds *cabal-install* with Cabal 3.x -- *not* ghc. The Cabal version shipped by `ghc` it completely unaffected by this change.
