From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Sun, 10 May 2020 08:17:36 +0000
Message-ID: <85136.c626291040@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-626291040
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps relevant for this discussion: `cabal` has a `--with-compiler` flag that allows you to specify a particular compiler. https://www.haskell.org/cabal/users-guide/installing-packages.html#cmdoption-setup-configure-with-compiler
