From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Tue, 01 May 2018 12:44:42 +0000
Message-ID: <39646.c385662557@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-385662557
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin I'm not absolutely sure what @Ericson2314 meant; so this is just a side note. But the expressions I construct from `.cabal` files *does* expose the componentes (lib, exes, ...) so in theory we could even build derivations for each of them on their own.
