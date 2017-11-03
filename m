From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 19:24:23 +0000
Message-ID: <31150.c341802723@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341802723
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @P-E-Meunier sorry, this was slacked too long on my todo list.

I *totally* understand, no problem at all. This was quite far from stable also, but it's been a good while since I've had to touch anything in generate-nix-pkg.

> Is generate-nix-pkg targeted towards rust stable?

Yes it is. Since it's not needed to use rust-utils.nix, I can even package it cargo-less in nixpkgs.

Any opinion on whether we should mirror all of crates.io here?
