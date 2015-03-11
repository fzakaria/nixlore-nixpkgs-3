From: "hesselink" <hesselink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building cabal-install fails with "duplicate symbols" error
Date: Wed, 11 Mar 2015 20:31:04 +0000
Message-ID: <6741.c78364401@nixpkgs.nixlore.dev>
In-Reply-To: <6741@nixpkgs.nixlore.dev>
References: <6741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6741#issuecomment-78364401
X-GitHub-Login: hesselink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying out the setup mentioned on [this haskell reddit post](http://www.reddit.com/r/haskell/comments/2yf1yc/how_to_install_ghc_and_cabal_under_nixos/cp8xeci). I just tried replacing it with `cabal-install` and that seems to have worked, and it even got me 1.22 instead of 1.18. So my problem is solved, feel free to close this bug if it's no longer relevant.
