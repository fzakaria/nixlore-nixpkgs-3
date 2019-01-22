From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build haddock-library with ghc863
Date: Tue, 22 Jan 2019 22:36:50 +0000
Message-ID: <54456.c456590389@nixpkgs.nixlore.dev>
In-Reply-To: <54456@nixpkgs.nixlore.dev>
References: <54456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54456#issuecomment-456590389
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc 863 came out after 18.09 branched off. I wonder if it has not gotten the updates since then?

You are probably going to be better off using haskell.packages.ghc844 (haskellPackages) for now. You can also try ghc 863 from unstable.
