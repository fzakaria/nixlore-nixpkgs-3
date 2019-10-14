From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 13:55:09 +0000
Message-ID: <71092.rc334494426@nixpkgs.nixlore.dev>
In-Reply-To: <71092.rc334468251@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev> <71092.rc334468251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#discussion_r334494426
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -30842,7 +30842,6 @@ self: {
>         description = "Run docker-compose with help from Nix/NixOS";
>         license = stdenv.lib.licenses.asl20;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

How can you tell I didn't run it?

Tbh I got a linker error in cabal2nix. I wrote an issue here to make that process reproducible if you're interested: https://github.com/NixOS/cabal2nix/issues/431
