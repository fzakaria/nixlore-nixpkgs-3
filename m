From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.3.0 -> 1.3.2
Date: Sat, 07 Dec 2019 11:18:08 +0000
Message-ID: <75137.rc355116369@nixpkgs.nixlore.dev>
In-Reply-To: <75137.rc355115745@nixpkgs.nixlore.dev>
References: <75137@nixpkgs.nixlore.dev> <75137.rc355115745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75137#discussion_r355116369
X-GitHub-Login: emmanuelrosa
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

I'm not certain about that. `name` is constructed with `stname` which comes from a function parameter of the `common` function. Well... the function's parameter is the set, but... you know what I mean ;)
