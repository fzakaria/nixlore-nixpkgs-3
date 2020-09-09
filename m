From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasper: delete from nixpkgs.
Date: Wed, 09 Sep 2020 19:03:29 +0000
Message-ID: <82564.c689756284@nixpkgs.nixlore.dev>
In-Reply-To: <82564@nixpkgs.nixlore.dev>
References: <82564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82564#issuecomment-689756284
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably need to drop this from cabal2nix https://github.com/NixOS/cabal2nix/blob/d3635a7eb003b08579ef41b7b41051699c369e85/src/Distribution/Nixpkgs/Haskell/FromCabal/License.hs#L112, and I think there needs to some code added somewhere to not bring in `hsmagick`. cc @peti
