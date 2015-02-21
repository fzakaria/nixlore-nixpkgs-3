From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod not currently compatible with Cabal 1.22
Date: Sat, 21 Feb 2015 14:24:29 +0000
Message-ID: <6496.c75373761@nixpkgs.nixlore.dev>
In-Reply-To: <6496@nixpkgs.nixlore.dev>
References: <6496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6496#issuecomment-75373761
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that `ghc-mod` doesn't care what version of `cabal-install` is used; what matters is the version of `Cabal`. IMHO, a simple fix should be to run `cabal configure --cabal-lib-version=1.18.1.5` to force use of the native version.
