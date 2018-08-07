From: "2mol" <2mol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Tue, 07 Aug 2018 16:00:56 +0000
Message-ID: <41340.c411109281@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-411109281
X-GitHub-Login: 2mol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also hitting the error `'cc' failed in phase 'Linker'` on mac. However, I get it without using anything `stack` related, I can consistently get the error with something like `cabal install hyper-haskell-server`.

Both `cabal-install-2.2.0.0` and `ghc-8.4.3` were recently installed from the unstable channel.
