From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No haddock manpage
Date: Wed, 12 Jun 2019 14:25:44 +0000
Message-ID: <63026.c501298009@nixpkgs.nixlore.dev>
In-Reply-To: <63026@nixpkgs.nixlore.dev>
References: <63026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63026#issuecomment-501298009
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think ghc provides a manpage for haddock. All of the documentation is in html:

https://haskell-haddock.readthedocs.io/en/latest/invoking.html

Since its Sphinx, it shouldn't be too hard to make it, but that should probably be brought up as a GHC ticket:

https://gitlab.haskell.org/ghc/ghc/blob/master/docs/users_guide/ghc.mk#L24
