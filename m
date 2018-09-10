From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why was `safe-money` renamed to `safe-money_0_7`?
Date: Mon, 10 Sep 2018 09:16:35 +0000
Message-ID: <46467.c419845171@nixpkgs.nixlore.dev>
In-Reply-To: <46467@nixpkgs.nixlore.dev>
References: <46467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46467#issuecomment-419845171
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found out why. It's because of this line.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L1768
if I just change that file, will it work as expected again?
