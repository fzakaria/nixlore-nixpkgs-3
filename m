From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Mon, 28 May 2018 14:23:05 +0000
Message-ID: <41029.c392540452@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-392540452
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nevermind. I found `haskell.packages.ghc822.jailbreak-cabal`. That override is necessary, unfortunately, because of issues with Cabal 1.22.x. I'll try whether I can find a less expensive solution.
