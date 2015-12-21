From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-android
Date: Mon, 21 Dec 2015 18:42:01 +0000
Message-ID: <9973.c166386307@nixpkgs.nixlore.dev>
In-Reply-To: <9973@nixpkgs.nixlore.dev>
References: <9973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9973#issuecomment-166386307
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geraldus Sure. I love to discuss about it. Currently, ghc-android environment is well integrated with nixpkgs (in haskell-ng way.) 

Currently nix-build-ghc-android has a copy of haskell-modules from nixpkgs not to mess up nixpkgs main trunk, but I think it's quite possible to be included in nixpkgs although we need to make some standardization in naming etc. One issue is all native dependencies must be cross-compiled, so how to systematically name them in the current nixpkgs.
