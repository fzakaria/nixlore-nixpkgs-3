From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Full support for CHICKEN eggs in Nix
Date: Tue, 28 Oct 2014 11:49:05 +0000
Message-ID: <4682.c60743684@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682#issuecomment-60743684
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand? `fetchegg` is a fixed-output derivation. But that's just the equivalent of `fetchurl` for chicken-egggs. `eggDerivation` builds an egg and is just a derivative of `mkDerivation`.

Ah. I only used Chicken briefly and without eggs, so I got mistaken. 
Sorry
