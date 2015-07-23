From: "spl" <spl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs broken due to lens >= 4.12
Date: Thu, 23 Jul 2015 07:33:44 +0000
Message-ID: <8948.c124005468@nixpkgs.nixlore.dev>
In-Reply-To: <8948@nixpkgs.nixlore.dev>
References: <8948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8948#issuecomment-124005468
X-GitHub-Login: spl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we can (or rather: should) fix this in Nixpkgs. This ought to be fixed upstream, and then we'll pick up the new version ASAP for distribution.

I assume “this” means the lens upper bound version. If so, that's fine.

How do we prevent ghcjs from becoming broken by another Hackage package update (e.g [these](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/haskell-modules/hackage-packages.nix))?
