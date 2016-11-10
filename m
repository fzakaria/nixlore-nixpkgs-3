From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 05:00:21 +0000
Message-ID: <16540.rc87328941@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.de87138b9ac1@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.de87138b9ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87328941
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
> @@ -16,13 +16,13 @@ let
>    };
>  in stdenv.mkDerivation rec {
>    name    = "xcbuild-${stdenv.lib.substring 0 8 version}";
> -  version = "49f8a5923f1381f87ac03ad4c1b138d1d2b74369";
> +  version = "ef95e55f4732e26c83b4a8cb266f21c6897b309c";

This points to a pr so need to update it once pr is merged.
