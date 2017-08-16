From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Wed, 16 Aug 2017 20:57:06 +0000
Message-ID: <28053.rc133564750@nixpkgs.nixlore.dev>
In-Reply-To: <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r133564750
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/3.24/core/gnome-control-center/default.nix
> @@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
>  
>    preFixup = with gnome3; ''
>      gappsWrapperArgs+=(
> -      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share:${sound-theme-freedesktop}/share"
> +      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share:${sound-theme-freedesktop}/share:$out/share/gnome-control-center"

Another rebase artefact.
