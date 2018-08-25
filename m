From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-hs: fix build
Date: Sat, 25 Aug 2018 21:11:02 +0000
Message-ID: <45633.rc212809106@nixpkgs.nixlore.dev>
In-Reply-To: <45633@nixpkgs.nixlore.dev>
References: <45633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45633#discussion_r212809106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/hunspell-1.6.patch b/pkgs/development/haskell-modules/patches/hunspell-1.6.patch
> @@ -0,0 +1,30 @@
> +diff -Naur hunspell-hs-0.1.0.0.orig/hunspell-hs.cabal hunspell-hs-0.1.0.0/hunspell-hs.cabal

It might be nicer to obtain the patch with `fetchpatch` from the commit in the PR.
