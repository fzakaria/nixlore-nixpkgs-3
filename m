From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: support building with integer-simple
Date: Wed, 01 Feb 2017 11:25:08 +0000
Message-ID: <22121.rc98873861@nixpkgs.nixlore.dev>
In-Reply-To: <22121.rc98867493@nixpkgs.nixlore.dev>
References: <22121@nixpkgs.nixlore.dev> <22121.rc98867493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22121#discussion_r98873861
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -1,6 +1,16 @@
>  { pkgs, callPackage, stdenv, buildPlatform, targetPlatform }:
>  
> -rec {
> +let # These are the GHC versions that support building with integer-simple.

@peti something like this:

https://github.com/LumiGuide/nixpkgs/commit/ae72fef9398333cb2f46f6be66f723bd3fca7216
