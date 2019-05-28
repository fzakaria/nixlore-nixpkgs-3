From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update ipython-kernel, ghc-parser, ihaskell to latest versions
Date: Tue, 28 May 2019 07:20:56 +0000
Message-ID: <60825.c496396057@nixpkgs.nixlore.dev>
In-Reply-To: <60825@nixpkgs.nixlore.dev>
References: <60825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60825#issuecomment-496396057
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @vaibhavsagar there is nothing to do apart from pushing them on hackage.
There is a regular automatic update from hackage (every day ?) available at https://github.com/NixOS/nixpkgs/tree/haskell-updates .
Otherwise you should read the readme of cabal2nix. I've recently experimented a bit with this so https://github.com/NixOS/nixpkgs/pull/62105 may help you
