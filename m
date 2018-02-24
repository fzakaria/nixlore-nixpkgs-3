From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: fixed mime types
Date: Sat, 24 Feb 2018 11:30:54 +0000
Message-ID: <35458.rc170419143@nixpkgs.nixlore.dev>
In-Reply-To: <35458.rc170418782@nixpkgs.nixlore.dev>
References: <35458@nixpkgs.nixlore.dev> <35458.rc170418782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35458#discussion_r170419143
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/nautilus/default.nix b/pkgs/desktops/gnome-3/core/nautilus/default.nix
> @@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
>        # Thumbnailers
>        --prefix XDG_DATA_DIRS : "${gdk_pixbuf}/share"
>        --prefix XDG_DATA_DIRS : "${librsvg}/share"
> +      --prefix XDG_DATA_DIRS : "${shared_mime_info}/share"

Thanks a lot for the tips. Changed :+1:
