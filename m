From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gnome_vfs: openssl-1.1 patch
Date: Mon, 11 Nov 2019 21:15:58 +0000
Message-ID: <72986.rc344912880@nixpkgs.nixlore.dev>
In-Reply-To: <72986.rc344897578@nixpkgs.nixlore.dev>
References: <72986@nixpkgs.nixlore.dev> <72986.rc344897578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72986#discussion_r344912880
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix b/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [ GConf glib ];
>  
> +  patches = [ ./gnome-vfs-2.24.4-openssl-1.1.patch ];

done!
