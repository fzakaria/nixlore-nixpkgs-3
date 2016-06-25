From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override core packages in ghc
Date: Sat, 25 Jun 2016 02:50:28 +0000
Message-ID: <3822.c228504209@nixpkgs.nixlore.dev>
In-Reply-To: <3822@nixpkgs.nixlore.dev>
References: <3822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3822#issuecomment-228504209
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here I see that GHC use older ghc to build https://github.com/NixOS/nixpkgs/blob/8d86c8274f8cf31d096763839346388c20ce29a2/pkgs/top-level/haskell-packages.nix#L42

Is it that place to override bundled Cabal?
