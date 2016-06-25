From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: cleanup
Date: Sat, 25 Jun 2016 18:34:16 +0000
Message-ID: <16467.c228563937@nixpkgs.nixlore.dev>
In-Reply-To: <16467@nixpkgs.nixlore.dev>
References: <16467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16467#issuecomment-228563937
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz: I think the test was already failing here: http://hydra.nixos.org/build/37072853
If you click on the [input change](http://hydra.nixos.org/api/scmdiff?branch=&type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev1=21f9180d49d1d911668620f3d8897c1e1352672a&rev2=7a93926a91ea52dc7d6590dd7955097379ee263a), it seems my change is not involved.
Also networkmanager isn't even included in the test, is it?

Also I cannot reproduce the failure locally: `nix-build nixos/release.nix -A tests.avahi`  succeeds.
