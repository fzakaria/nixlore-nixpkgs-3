From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Wed, 24 Jun 2020 13:29:27 +0000
Message-ID: <66277.c648820651@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-648820651
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that also brings down size of final ghc, so hopefully this should be fixed once `haskell-updates` branch is merged to master.
