From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: fix build on release-19.09
Date: Fri, 11 Oct 2019 15:43:49 +0000
Message-ID: <70936.rc334056321@nixpkgs.nixlore.dev>
In-Reply-To: <70936.rc333799423@nixpkgs.nixlore.dev>
References: <70936@nixpkgs.nixlore.dev> <70936.rc333799423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70936#discussion_r334056321
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -104497,7 +104497,6 @@ self: {
>         description = "A static website compiler library";
>         license = stdenv.lib.licenses.bsd3;
>         hydraPlatforms = stdenv.lib.platforms.none;

Right, I removed the line.
