From: "vklquevs" <vklquevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Stack project setup fails at getProtocolByName
Date: Wed, 02 Nov 2016 20:05:35 +0000
Message-ID: <19526.c257982740@nixpkgs.nixlore.dev>
In-Reply-To: <19526@nixpkgs.nixlore.dev>
References: <19526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19526#issuecomment-257982740
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, gotcha. Thanks; what I should be doing, then, is treating the haskell part as a normal Nix package (I've got the output of `cabal2nix` as a starting point) and building it as usual.
