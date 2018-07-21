From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Sat, 21 Jul 2018 18:37:15 +0000
Message-ID: <43900.c406815229@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-406815229
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've just completed an `nix-shell -p nox --run "nox-review pr 43900"` all things build except `hhvm`, but I can also note that this is not a new issue.

So I'd say you're good to go with this :+1: 

EDIT: Also, don't ask me why hhvm doesn't build. I just know that it doesn't from testing PHP PR's before and noticing that it haven't happened due to PHP upgrades.

EDIT2: Wrote an issue about it here: https://github.com/NixOS/nixpkgs/issues/43911
