From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal builder fails with recent snapshots of ghc 7.9.x
Date: Wed, 14 Jan 2015 10:43:52 +0000
Message-ID: <4886.c69898534@nixpkgs.nixlore.dev>
In-Reply-To: <4886@nixpkgs.nixlore.dev>
References: <4886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4886#issuecomment-69898534
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in the current `master` branch. Use the `haskell-ng.packages.ghcHEAD` package set.
