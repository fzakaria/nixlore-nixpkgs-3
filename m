From: "LightAndLight" <LightAndLight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for mkDerivation
Date: Wed, 06 May 2020 23:57:16 +0000
Message-ID: <18678.c624952016@nixpkgs.nixlore.dev>
In-Reply-To: <18678@nixpkgs.nixlore.dev>
References: <18678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18678#issuecomment-624952016
X-GitHub-Login: LightAndLight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree that this issue should be resolved, having stumbled upon it today when trying to write a derivation. I'm familiar with nix but don't use `mkDerivation` often, so I needed a refresh.

I think that the documentation as it stands, while extensive, is not designed to efficiently convey the necessary information.

[Here is an example I hacked together](http://blog.ielliott.io/nix-docs/mkDerivation.html) that's equivalent[^1] to https://nixos.org/nixpkgs/manual/#sec-using-stdenv, but I find much easier to consume. What do you think of this style of presentation?

[^1]: Minus a few details that I left out for reasons of time
