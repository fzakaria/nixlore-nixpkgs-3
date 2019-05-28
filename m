From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update ipython-kernel, ghc-parser, ihaskell to latest versions
Date: Tue, 28 May 2019 09:22:39 +0000
Message-ID: <60825.c496436971@nixpkgs.nixlore.dev>
In-Reply-To: <60825@nixpkgs.nixlore.dev>
References: <60825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60825#issuecomment-496436971
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaibhavsagar, the latest version of every Hackage package *is* in `haskell-packages.nix`. If these packages you've mentioned are in Stackage Nightly, then we have them. If think that a specific version of any of those packages is missing, then please make sure to include that information in your bug report.

Looking at `ghc-parser` as an example, the latest version is 0.2.0.3 -- and that is the version Nixpkgs `master` has, too. I notice that `ghc-parser` is marked "broken", though. Apparently, the build in Nixpkgs did not succeed?
