From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow nixos-rebuild (1h+) for XMonad
Date: Wed, 24 Jan 2018 00:08:31 +0000
Message-ID: <34208.c359975513@nixpkgs.nixlore.dev>
In-Reply-To: <34208@nixpkgs.nixlore.dev>
References: <34208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34208#issuecomment-359975513
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't XMonad use GHC to compile its configuration? You probably need it, the question is why Nix is not taking it from the binary cache.
Try also checking the store for [corruption](https://nixos.org/nixos/manual/index.html#sec-nix-store-corruption).
