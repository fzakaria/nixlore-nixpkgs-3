From: "davorb" <davorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-facebook: init at 66ee77378d82
Date: Sat, 08 Oct 2016 16:42:07 +0000
Message-ID: <19362.rc82505704@nixpkgs.nixlore.dev>
In-Reply-To: <19362.rc82505676@nixpkgs.nixlore.dev>
References: <19362@nixpkgs.nixlore.dev> <19362.rc82505676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19362#discussion_r82505704
X-GitHub-Login: davorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, pidgin, glib, json_glib } :
> +
> +stdenv.mkDerivation rec {
> +  name = "purple-facebook-${version}";
> +  version = "66ee77378d82";
> +
> +  src = fetchurl {
> +    url = "https://github.com/dequis/purple-facebook/releases/download/66ee77378d82/purple-facebook-${version}.tar.gz";

Nice catch :+1:
