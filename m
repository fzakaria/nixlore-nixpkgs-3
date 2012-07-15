From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add haskell-lambdabot
Date: Sun, 15 Jul 2012 01:18:27 +0000
Message-ID: <49.c6988158@nixpkgs.nixlore.dev>
In-Reply-To: <49@nixpkgs.nixlore.dev>
References: <49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49#issuecomment-6988158
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to build this I get "function called without required argument `brainfuck'". Did you commit every file you added?

By the way, was this generated with cabal2nix? It looks like it to my naive eye, but if not I think @peti and @kosmikus prefer that packages added to haskellPackages be generated that way.
