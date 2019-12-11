From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 19:04:18 +0000
Message-ID: <75494.rc356778802@nixpkgs.nixlore.dev>
In-Reply-To: <75494.rc356774670@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.rc356774670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356778802
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, gtk-engine-murrine
> +, gdk-pixbuf
> +, librsvg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pop-gtk-theme";
> +  version = "8ddf0fcad13c6a3f4fab2772b45561d74a8b4cce";

Noted, thank you
