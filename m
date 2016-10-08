From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: renamed without camelCase
Date: Sat, 08 Oct 2016 09:23:35 +0000
Message-ID: <19356.rc82499246@nixpkgs.nixlore.dev>
In-Reply-To: <19356.patch.68ae705ce5ac@nixpkgs.nixlore.dev>
References: <19356@nixpkgs.nixlore.dev> <19356.patch.68ae705ce5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19356#discussion_r82499246
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -15087,7 +15087,7 @@ self: {
>         hydraPlatforms = stdenv.lib.platforms.none;
>       }) {};
>  
> -  "ShellCheck" = callPackage
> +  "shellcheck" = callPackage

Please note the header at the top of this file:

> /\* hackage-packages.nix is an auto-generated file -- DO NOT EDIT! */
