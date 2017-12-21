From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Thu, 21 Dec 2017 20:17:02 +0000
Message-ID: <32947.rc158369097@nixpkgs.nixlore.dev>
In-Reply-To: <32947.rc158367793@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev> <32947.rc158367793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#discussion_r158369097
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/haddock-library-system-attoparsec.patch b/pkgs/development/haskell-modules/patches/haddock-library-system-attoparsec.patch
> @@ -0,0 +1,46 @@
> +diff -Naur haddock-library-1.4.4-orig/haddock-library.cabal haddock-library-1.4.4/haddock-library.cabal

This one isn't available elsewhere. I should probably open an issue upstream, this is only needed because install doesn't work right yet with sublibraries.
