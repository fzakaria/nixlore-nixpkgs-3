From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquid haskell can't find module
Date: Fri, 22 May 2015 18:38:30 +0000
Message-ID: <7945.c104740053@nixpkgs.nixlore.dev>
In-Reply-To: <7945@nixpkgs.nixlore.dev>
References: <7945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7945#issuecomment-104740053
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `$HOME/.nix-profile/bin/` bit needs to be adapted to whatever location your compiler is installed at. The point is that `$NIX_GHC` et al must be defined and must point to valid locations, otherwise your installation won't work properly.
