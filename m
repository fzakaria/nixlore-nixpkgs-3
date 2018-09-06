From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable parallel building for backpack packages
Date: Thu, 06 Sep 2018 16:09:07 +0000
Message-ID: <46164.c419151742@nixpkgs.nixlore.dev>
In-Reply-To: <46164@nixpkgs.nixlore.dev>
References: <46164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46164#issuecomment-419151742
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy what do you mean with parallel building? Building multiple derivations of Haskell packages in parallel or building a single derivation of a Haskell package with [`enableParallelBuilding`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L51) enabled?
