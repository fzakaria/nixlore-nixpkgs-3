From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install can't find ar
Date: Sun, 23 Jun 2019 12:59:13 +0000
Message-ID: <55995.c504749468@nixpkgs.nixlore.dev>
In-Reply-To: <55995@nixpkgs.nixlore.dev>
References: <55995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55995#issuecomment-504749468
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it depends on the nix file the shell is loading? In my case I'm using `nixpkgs.pkgs.haskell.packages.ghc864.callPackage` which probably has `ar` defined as a build input.
