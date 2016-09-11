From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Searching is broken for every Haskell compiler except GHC801
Date: Sun, 11 Sep 2016 10:57:36 +0000
Message-ID: <17752.c246174290@nixpkgs.nixlore.dev>
In-Reply-To: <17752@nixpkgs.nixlore.dev>
References: <17752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17752#issuecomment-246174290
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -f "<nixpkgs>" -qaP -A haskell.packages.ghc7103` works for me. (As well as for `haskellPackages`.)
