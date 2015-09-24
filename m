From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: make `ghc` and `cabal-install` visible
Date: Thu, 24 Sep 2015 11:13:42 +0000
Message-ID: <10035.c142900061@nixpkgs.nixlore.dev>
In-Reply-To: <10035@nixpkgs.nixlore.dev>
References: <10035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10035#issuecomment-142900061
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that `ghc`, `cabal-install`, and `stack` are all you need to develop Haskell software on NixOS, and those are also tools that make sense outside of a `ghcWithPackages` environment. So having them in the top-level seems like a good idea.
