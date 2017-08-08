From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHC Head updates
Date: Tue, 08 Aug 2017 18:22:20 +0000
Message-ID: <28044.rc131992931@nixpkgs.nixlore.dev>
In-Reply-To: <28044.rc131983066@nixpkgs.nixlore.dev>
References: <28044@nixpkgs.nixlore.dev> <28044.rc131983066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28044#discussion_r131992931
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -5,15 +5,15 @@
>    # If enabled GHC will be build with the GPL-free but slower integer-simple
>    # library instead of the faster but GPLed integer-gmp library.
>  , enableIntegerSimple ? false, gmp
> +, version ? "8.3.20170808"

I wish there was a way for mkDerivation to take a fixed point...
