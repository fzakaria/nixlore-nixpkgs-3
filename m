From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod shouldn't pull in emacs by default
Date: Fri, 16 Jan 2015 21:04:54 +0000
Message-ID: <4561.c70321959@nixpkgs.nixlore.dev>
In-Reply-To: <4561@nixpkgs.nixlore.dev>
References: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561#issuecomment-70321959
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please just use the multiple-outputs feature instead of creating a separate package.

You're most welcome to fix this issue yourself if you have a prefered way of doing it ;)

> Or use some postInstall trick to remove the emacs reference in the output.

This defeats the point of ‘don't pull emacs in at all’ part.

EDIT: nixos/cabal2nix#132
