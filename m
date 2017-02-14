From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-pangocairo fails to build
Date: Tue, 14 Feb 2017 18:05:25 +0000
Message-ID: <21993.c279786440@nixpkgs.nixlore.dev>
In-Reply-To: <21993@nixpkgs.nixlore.dev>
References: <21993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21993#issuecomment-279786440
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire It seems to work now on the master branch. I could also build `gi-gtk-examples` with cabal2nix and a nix-shell.
