From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Fri, 23 Aug 2019 09:51:10 +0000
Message-ID: <67032.c524252190@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-524252190
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks very much for doing this. I also got `lapack` to build and run its tests inside nix: https://github.com/idontgetoutmuch/lapack. Yes maybe we can change the cabal file to autogenerate things. I think I will try to get blas-ffi to build in nix automatically and submit a PR for this package to nixpkgs. If someone manages to create a .cabal file that autogenerates enough for nix to build it then we can remove the additional nix derivation at that point.

Thanks once again for taking the time - much appreciated.
