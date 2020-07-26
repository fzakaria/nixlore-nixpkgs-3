From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeglut/Haskell problem
Date: Sun, 26 Jul 2020 15:10:26 +0000
Message-ID: <32280.c664000141@nixpkgs.nixlore.dev>
In-Reply-To: <32280@nixpkgs.nixlore.dev>
References: <32280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32280#issuecomment-664000141
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best approach is to use `cabal2nix`. That solves the issue for me.
