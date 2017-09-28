From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucharmap: 3.18.2 -> 10.0.1
Date: Thu, 28 Sep 2017 18:29:49 +0000
Message-ID: <29885.rc141699984@nixpkgs.nixlore.dev>
In-Reply-To: <29885.patch.1ae19b6c4e97@nixpkgs.nixlore.dev>
References: <29885@nixpkgs.nixlore.dev> <29885.patch.1ae19b6c4e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29885#discussion_r141699984
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gucharmap/default.nix b/pkgs/desktops/gnome-3/core/gucharmap/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv, intltool, fetchurl, pkgconfig, gtk3
>  , glib, desktop_file_utils, bash, appdata-tools
> -, makeWrapper, gnome3, file, itstool, libxml2 }:
> +, wrapGAppsHook, gnome3, file, itstool, libxml2

`file` is no longer used. Otherwise, it looks good to me.
