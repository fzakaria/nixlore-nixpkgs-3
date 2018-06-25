From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Setup: configure script not found." Error when building haskell package from ghc822
Date: Mon, 25 Jun 2018 11:43:33 +0000
Message-ID: <42559.c399923081@nixpkgs.nixlore.dev>
In-Reply-To: <42559@nixpkgs.nixlore.dev>
References: <42559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42559#issuecomment-399923081
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I close this as there are 2 alternatives (thanks @cocreature ):
using:
`network = newHaskellPkgs.callHackage "network" "2.6.3.5" {};` or using `overrideCabal`
