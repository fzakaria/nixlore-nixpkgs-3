From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Passthru deriver
Date: Thu, 09 Aug 2018 18:34:59 +0000
Message-ID: <44356.c411854890@nixpkgs.nixlore.dev>
In-Reply-To: <44356@nixpkgs.nixlore.dev>
References: <44356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44356#issuecomment-411854890
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I wonder if we shouldn't name it: `cabal2nixDerivation` or `cabal2nixDrv` since it evaluates to a path of a .drv file in the nix store.
