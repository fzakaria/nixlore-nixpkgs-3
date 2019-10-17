From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong documentation for non-free packages
Date: Thu, 17 Oct 2019 00:24:24 +0000
Message-ID: <67830.c542944140@nixpkgs.nixlore.dev>
In-Reply-To: <67830@nixpkgs.nixlore.dev>
References: <67830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67830#issuecomment-542944140
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder though: Is checking the names the right approach at all for whitelisting a known set of packages? Wouldn't it better refer to them by their attribute path, e.g. `pkgs.steam`? If so, what is the attribute path of packages that are nested into other packages, such as [`steam-runtime`](https://github.com/NixOS/nixpkgs/blob/d3a928f30d216dd6627e7c7da24c43851b86d156/pkgs/games/steam/default.nix#L11) and [`steam-original`](https://github.com/NixOS/nixpkgs/blob/d3a928f30d216dd6627e7c7da24c43851b86d156/pkgs/games/steam/default.nix#L13)?
