From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: 1.3 -> 1.5 (unbreak)
Date: Mon, 22 Jun 2020 13:26:53 +0000
Message-ID: <85330.rc443556331@nixpkgs.nixlore.dev>
In-Reply-To: <85330.patch.05a16be9c5ab@nixpkgs.nixlore.dev>
References: <85330@nixpkgs.nixlore.dev> <85330.patch.05a16be9c5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85330#discussion_r443556331
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -8,15 +8,13 @@
>  , enableDocs ? false }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.3";
> +  version = "1.5";

Seems like 1.6 is out now.
