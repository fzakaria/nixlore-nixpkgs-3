From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome fixes (gnome-documents and eog)
Date: Fri, 18 Jan 2019 13:19:10 +0000
Message-ID: <54268.rc249039038@nixpkgs.nixlore.dev>
In-Reply-To: <54268.rc249038417@nixpkgs.nixlore.dev>
References: <54268@nixpkgs.nixlore.dev> <54268.rc249038417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54268#discussion_r249039038
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix b/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix
> @@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
>      gnome-desktop libzapojit libgepub
>    ];
>  
> +  patches = [
> +    # fix RPATH to libgd
> +    ./libgd.patch

Can do :+1:
