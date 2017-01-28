From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: support building with integer-simple
Date: Sat, 28 Jan 2017 13:32:45 +0000
Message-ID: <22121.c275848359@nixpkgs.nixlore.dev>
In-Reply-To: <22121@nixpkgs.nixlore.dev>
References: <22121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22121#issuecomment-275848359
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another commit that answers my first and second questions. I provide convenient names ro get a GHC compiler build with `integer-simple` and to get a package set supporting `integer-simple`:

The attribute `pkgs.haskell.compiler.integer-simple."${ghcVersion}"` provides a GHC compiler build with `integer-simple`.

Similarly, the attribute `pkgs.haskell.packages.integer-simple."${ghcVersion}"` provides a package set supporting `integer-simple`.
