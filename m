From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hail: add patches to relax cabal dependencies
Date: Thu, 07 Nov 2019 20:47:58 +0000
Message-ID: <72923.rc343866584@nixpkgs.nixlore.dev>
In-Reply-To: <72923@nixpkgs.nixlore.dev>
References: <72923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72923#discussion_r343866584
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -11942,21 +11942,22 @@ self: {
>  
>    "LDAPv3" = callPackage
>      ({ mkDerivation, base, base-encoding, binary, bytestring
> -     , containers, deepseq, int-cast, newtype, quickcheck-instances

This file shouldn't be modified either, since @peti does it once a week or so.
