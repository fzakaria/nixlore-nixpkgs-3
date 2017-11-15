From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 15 Nov 2017 20:06:10 +0000
Message-ID: <31150.c344712500@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-344712500
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier 
> If you want to use carnix to generate Nix expressions, you can do that, but you don't have to, you can just update your Nix expressions manually.

Come to think of it, the clean solution to this is to have a hand-maintained override.nix that injects the necessary dependencies and doesn't require messing with a sqlite db or editing generated code.
