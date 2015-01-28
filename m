From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad is broken
Date: Wed, 28 Jan 2015 10:42:33 +0000
Message-ID: <6022.c71813791@nixpkgs.nixlore.dev>
In-Reply-To: <6022@nixpkgs.nixlore.dev>
References: <6022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6022#issuecomment-71813791
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the best way to ensure that `xmonad` works properly in the future is to port the NixOS module to the `haskell-ng` package set (which should not be difficult). Many Haskell users in Nix have converted already, and so the stuff in `haskellPackages` doesn't get as much anymore attention as it used to.
