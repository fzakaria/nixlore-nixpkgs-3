From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sun, 17 Jun 2018 23:04:22 +0000
Message-ID: <42122.rc195944444@nixpkgs.nixlore.dev>
In-Reply-To: <42122.rc195944344@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.rc195944344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r195944444
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/default.nix b/pkgs/development/guile-modules/guile-reader/default.nix
> @@ -13,7 +13,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [ ./0001-fix-prototypes.diff ];
> +
> +
> +
> +
> +  patches = [
> +     fetchurl {

ok!
