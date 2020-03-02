From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.taffybar: Fix compilation with ghc882
Date: Mon, 02 Mar 2020 08:55:33 +0000
Message-ID: <81436.c593291610@nixpkgs.nixlore.dev>
In-Reply-To: <81436@nixpkgs.nixlore.dev>
References: <81436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81436#issuecomment-593291610
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you've already marked these four packages as unbroken, this PR is complete.  I'll merge it in!

`hackage-packages.nix` gets regenerated about once a day, so if you watch the `haskell-updates` branch,  you should see it be regenerated soon, and then you can use `taffybar` like normal.
