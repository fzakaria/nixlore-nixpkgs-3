From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide our manuals (nix, nixOS, nixOps) as pdf
Date: Sat, 24 Dec 2016 14:30:21 +0000
Message-ID: <21391.c269086562@nixpkgs.nixlore.dev>
In-Reply-To: <21391@nixpkgs.nixlore.dev>
References: <21391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21391#issuecomment-269086562
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both Nixpkgs and NixOS don't seem to provide function that builds the PDF versions, but it shouldn't be hard to add that.

### Nixpkgs
https://github.com/NixOS/nixpkgs/blob/master/doc/default.nix
Checkout `nixpkgs`, then `$ nix-build -A doc`. There doesn't seem to be a function for building a PDF but that should be straightforward to add.

### NixOS
https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L97
Checkout `nixpkgs`, then `$ nix-build -A manual nixos/release.nix`
