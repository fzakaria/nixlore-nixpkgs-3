From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 23 Oct 2014 14:20:14 +0000
Message-ID: <2689.c60245770@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60245770
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Total guesswork: ghc with CPP uses the C compiler it has avaliable right? Does the impurity of nix on OS X mean we're still using the system C compiler to build stuff? At least on my machine there are always tons of messages to do with strip and my local X code tools whenever u build something using nix. That could explain the difference, if the hydra boxes have a wrong/old/bad system c compiler but everyone locally has a good one?
