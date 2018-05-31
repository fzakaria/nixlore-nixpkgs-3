From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-index exits with an error
Date: Thu, 31 May 2018 11:00:08 +0000
Message-ID: <41229.c393494499@nixpkgs.nixlore.dev>
In-Reply-To: <41229@nixpkgs.nixlore.dev>
References: <41229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41229#issuecomment-393494499
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe cabal2nix needs an update to handle the libglvnd changes.

https://github.com/NixOS/cabal2nix/blob/5046ae5ec00d6c6890c8d3b69fb72f7acf997841/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L200
