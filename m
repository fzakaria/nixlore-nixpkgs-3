From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.3.0 -> 1.3.2
Date: Sat, 07 Dec 2019 11:44:19 +0000
Message-ID: <75137.rc355117504@nixpkgs.nixlore.dev>
In-Reply-To: <75137.rc355115745@nixpkgs.nixlore.dev>
References: <75137@nixpkgs.nixlore.dev> <75137.rc355115745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75137#discussion_r355117504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -3,19 +3,19 @@
>  let
>    common = { stname, target, postInstall ? "" }:
>      buildGoModule rec {
> -      version = "1.3.0";
> +      version = "1.3.2";
>        name = "${stname}-${version}";

yes, didn't see it was `stname` . `pname = stname;` could be a different way (or renaming stname to pname then inherit pname
