From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 06:37:40 +0000
Message-ID: <41162.rc191122098@nixpkgs.nixlore.dev>
In-Reply-To: <41162.r123635159@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev> <41162.r123635159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#discussion_r191122098
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -14,18 +14,17 @@ with stdenv.lib;
> [...]
>    optionOnOff = option: "${if option then "on" else "off"}";
> -  urlVersion = replaceStrings ["."] ["_"];
>  in
>  
>  stdenv.mkDerivation rec {
>    name = "simgrid-${version}";
> -  version = "3.17";
> +  version = "3.19.1";

version bump
