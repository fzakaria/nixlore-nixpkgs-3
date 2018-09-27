From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Thu, 27 Sep 2018 13:38:17 +0000
Message-ID: <46453.c425095843@nixpkgs.nixlore.dev>
In-Reply-To: <46453@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#issuecomment-425095843
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should we test to assure this works and doesn't regress?

People who develop Haskell code with Nix should be able to switch their development environment to the new code and everything should still work. In particular, `ghcWithPackages` and `ghcWithHoogle` should work properly with those changes applied.
