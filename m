From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build statically linked Haskell binaries?
Date: Wed, 18 Mar 2015 17:48:53 +0000
Message-ID: <6855.c83088036@nixpkgs.nixlore.dev>
In-Reply-To: <6855@nixpkgs.nixlore.dev>
References: <6855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6855#issuecomment-83088036
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our builder doesn't use `cabal-install`. We build by running `runhaskell Setup.hs configure && runhaskell Setup.hs build`. Maybe that makes a difference?
