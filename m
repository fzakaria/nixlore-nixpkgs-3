From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 12:18:48 +0000
Message-ID: <86659.rc419393607@nixpkgs.nixlore.dev>
In-Reply-To: <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev> <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#discussion_r419393607
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -107671,7 +107669,6 @@ self: {
>         testToolDepends = [ hspec-discover ];
>         description = "Library exposing some functionality of Haddock";
>         license = stdenv.lib.licenses.bsd2;
> -       hydraPlatforms = stdenv.lib.platforms.none;

Looks good, thanks.
