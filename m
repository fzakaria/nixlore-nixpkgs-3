From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overmind: 2.0.1 -> 2.0.2
Date: Wed, 10 Jul 2019 19:27:29 +0000
Message-ID: <64600.c510195809@nixpkgs.nixlore.dev>
In-Reply-To: <64600@nixpkgs.nixlore.dev>
References: <64600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64600#issuecomment-510195809
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... Personally I'm not a fan of `buildGoModule` as it abuses fixed-output derivations..
I think I'll run `vgo2nix` on this instead.

See https://github.com/NixOS/nix/issues/2270
