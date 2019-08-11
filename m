From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ofborg eval
Date: Sun, 11 Aug 2019 22:15:24 +0000
Message-ID: <66495.rc312756518@nixpkgs.nixlore.dev>
In-Reply-To: <66495.rc312756408@nixpkgs.nixlore.dev>
References: <66495@nixpkgs.nixlore.dev> <66495.rc312756408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66495#discussion_r312756518
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -119541,8 +119541,6 @@ self: {
>         testToolDepends = [ hspec-discover ];
>         description = "A modern format for Haskell packages";
>         license = stdenv.lib.licenses.mit;
> -       hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

Explained in https://github.com/NixOS/nixpkgs/pull/66493#issuecomment-520264858
