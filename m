From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Fri, 30 Aug 2019 17:18:50 +0000
Message-ID: <67636.c526680756@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-526680756
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh But i want nix-env -iA to also have those override specific to each computer
not just the configuration.nix when nix-rebuild switch

i'm using the same overlay file both in my configuration.nix and my .config/nixpkgs/overlays.nix
it is just an import

So NO it isn't possible to go the other way arround
