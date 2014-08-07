From: "monocell" <monocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: haskell xorshift
Date: Thu, 07 Aug 2014 22:59:57 +0000
Message-ID: <3483.c51543891@nixpkgs.nixlore.dev>
In-Reply-To: <3483@nixpkgs.nixlore.dev>
References: <3483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3483#issuecomment-51543891
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for information. If you don't mind me asking, how do you fix things that are not currently handled by cabal2nix? For example gloss-raster doesn't build anymore because repa was upgraded, but it compiles fine against 3.3 as well, so it's just the cabal file that needs a change.
