From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1-haskell: unbreak via override
Date: Sat, 14 Mar 2020 11:18:38 +0000
Message-ID: <82562.c599042779@nixpkgs.nixlore.dev>
In-Reply-To: <82562@nixpkgs.nixlore.dev>
References: <82562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82562#issuecomment-599042779
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtobin Thanks for looking into this.

Can you instead fix this in `cabal2nix`?  That way we can have `pkgs.secp256k1` set correctly for all Haskell packages that use it.
