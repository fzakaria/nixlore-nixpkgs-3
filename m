From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Mon, 06 Oct 2014 12:57:49 +0000
Message-ID: <2689.c58012756@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-58012756
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use to keep applying this to the `git-annex` and `fsnotify` expressions, but @peti asked me to stop doing that, and I simply haven't spent the time to learn `cabal2nix` well enough to maintain the changes there.  This is one reason why I don't like having expression details split between `nixpkgs` and other projects, although I recognize that it makes maintaining zillions of Haskell packages much easier.
